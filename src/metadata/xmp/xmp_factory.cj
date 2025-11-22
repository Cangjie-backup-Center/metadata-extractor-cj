/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.xmp


public class XMPMetaFactory{

    public static func parseFromBuffer(buffer:Array<UInt8>):XMPMeta{
        var xmpStr = String.fromUtf8(buffer)
        var xmpMeta:XMPMeta = XMPMeta(countLeafNodes(xmpStr))
        return xmpMeta
    }

    /**
     * 自研算法统计叶子节点：没有子标签的标签节点
     */
    private static func countLeafNodes(xmp: String): Int32 {
        let processed = removeXmlComments(xmp).trimAscii()
        // 提取所有标签（仅保留标签名）
        let tagList = extractTags(processed)
        if (tagList.isEmpty()) {
            return 0
        }
        var leafCount : Int32 = 0
        var currentDepth = 0
        var i = 0
        // 新增：定义需要过滤的RDF容器标签（这些标签的属性/本身不算有效键值对）
        let rdfContainers = ["rdf:Seq", "rdf:Bag", "rdf:Alt", "rdf:Description"]

        while (i < tagList.size) {
            var currentTag = tagList[i]
            var tagName = getCleanTagName(currentTag)
            if (isStartTag(currentTag)) {
                currentDepth++; // 进入子层级
                if (!rdfContainers.contains(tagName) && i + 1 < tagList.size && isEndTag(tagList[i + 1]) && getCleanTagName(tagList[i + 1]) == tagName) {
                    // 无嵌套子标签，是叶子节点
                    leafCount++
                    // 跳过结束标签并回退层级
                    i = i + 2
                    currentDepth--
                } else {
                    // 有子标签，继续遍历
                    i++
                }
            } else if (isEndTag(currentTag)) {
                    currentDepth-- // 退出当前层级
                    i++
            } else  if (isSelfClosingTag(currentTag)) {
                // 自闭合标签视为叶子节点
                    leafCount++
                    i++
            }
            
        }
        return leafCount
    }

    /**
     * 新增辅助方法：统计单个标签中的属性个数（每个属性=1个Value）
     * 匹配XMP属性格式：xxx:xxx="xxx"（如stEvt:action="saved"）
     */
    private static func countAttributesInTag(tag: String): Int32 {
        let attrRegex = Regex("\\s*[a-zA-Z0-9:@\\._-]+=\"[^\"]*\"") // 匹配属性格式
        let matches = attrRegex.findAll(tag)
        return Int32(matches.size)
    }

    /**
     * 过滤 XML 注释（<!-- ... -->）
     */
    private static func removeXmlComments(xmp: String): String {
        let removeXmPComments = Regex("<!--[\\s\\S]*?-->")
        return removeXmPComments.replaceAll(xmp,"")
    }


    /**
     * 提取所有标签，返回标签字符串列表
     */
    private static func extractTags(xml: String): ArrayList<String> {
        let tags = ArrayList<String>()
        var start = 0
        while (start < xml.size) {
            let tagStartOpt = xml.indexOf(b'<', start)
            var tagStart = 0
            if(let Some(w) <- tagStartOpt){
                tagStart = w
            }
            if (tagStart == -1) {
                break
            }

            let tagEndOpt = xml.indexOf(b'>', tagStart)
            var tagEnd = 0
            if(let Some(w) <- tagEndOpt){
                tagEnd = w
            }
            if (tagEnd == -1) {
                break
            }
            
            tags.add(xml[tagStart..(tagEnd + 1)])
            start = tagEnd + 1
        }
        return tags
    }

    /**
     * 判断是否为开始标签（非自闭合）
     */
    private static func isStartTag(tag: String): Bool {
        return tag.startsWith("<") && !tag.startsWith("</") && !tag.endsWith("/>")
    }

    /**
     * 判断是否为结束标签
     */
    private static func isEndTag(tag: String): Bool {
        return tag.startsWith("</") && tag.endsWith(">")
    }

    /**
     * 判断是否为自闭合标签
     */
    private static func isSelfClosingTag(tag: String): Bool {
        return tag.startsWith("<") && !tag.startsWith("</") && tag.endsWith("/>")
    }

    /**
     * 从标签中提取纯标签名（去除命名空间前缀和属性）
     * 例如：<rdf:Description rdf:about=""> → "rdf:Description"
     */
    private static func getCleanTagName(tag: String): String {
        let name = tag.replace("/", "").replace(">", "").replace("<", "")
        if(let Some(spaceIndex) <- name.indexOf(b' ')){
            if(spaceIndex != -1){
                return name[0..spaceIndex]
            }else{
                return name
            }
        }
        return name
    }
}