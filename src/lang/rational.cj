/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang


public class Rational <: Equatable<Rational> & Comparable<Rational> & Serializable<Rational>  {
    private static let serialVersionUID = 510688928138848770

    private var _numerator: Int64

    private var _denominator: Int64

    public init(numerator: Int64, denominator: Int64) {
        _numerator = numerator
        _denominator = denominator
    }

    public func doubleValue(): Float64 {
        return if (_numerator == 0) { 0.0 } else { Float64(_numerator) / Float64(_denominator) }
    }

    public func floatValue(): Float32 {
        return if (_numerator == 0) { 0.0 } else { Float32(_numerator) / Float32(_denominator) }
    }

    public func byteValue(): UInt8 {
        return UInt8(doubleValue())
    }

    public func intValue(): Int32 {
        return Int32(doubleValue())
    }

    public func longValue(): Int64 {
        return Int64(doubleValue())
    }

    public func shortValue(): Int16 {
        return Int16(doubleValue())
    }

    public func getDenominator(): Int64 {
        return this._denominator
    }

    public func getNumerator(): Int64 {
        return this._numerator
    }

    public func getReciprocal(): Rational {
        return Rational(this._denominator, this._numerator)
    }

    /**
     * Creates a new instance of Rational.  Rational objects are immutable, so
     * once you've set your numerator and denominator values here, you're stuck
     * with them!
     */
    public func getAbsolute(): Rational {
        return Rational(abs(this._numerator), abs(this._denominator))
    }

    public func isInteger(): Bool {
        return _denominator == 1 || (_denominator != 0 && (_numerator % _denominator == 0)) || (_denominator == 0 && _numerator == 0)
    }

    /**
     * Returns the value of the specified number as a <code>long</code>.
     * This may involve rounding or truncation.  This implementation simply
     * casts the result of {@link Rational#doubleValue} to <code>long</code>.
     *
     * @return the numeric value represented by this object after conversion
     *         to type <code>long</code>.
     */
    public func isZero(): Bool {
        return _numerator == 0 || _denominator == 0
    }

    /**
     * True if the value is non-zero and numerator and denominator are either both positive or both negative.
     */
    public func isPositive(): Bool {
        return !isZero() && (_numerator > 0 == _denominator > 0)
    }

    public func toString(): String {
        return _numerator.toString() + "/" + _denominator.toString()
    }

    public func toSimpleString(allowDecimal: Bool): String {
        if (_denominator == 0 && _numerator != 0) {
            return toString()
        } else {
            if (isInteger()) {
                return intValue().toString()
            } else {
                let simplifiedInstance = getSimplifiedInstance()
                if (allowDecimal) {
                    let doubleString: String = simplifiedInstance.doubleValue().toString()
                    let str = doubleString.trimEnd("0")
                    if (Int64(str.size) < 5) {
                        return str
                    }
                }
                return simplifiedInstance.toString()
            }
        }
    }


    /* 实现 Serializable 接口的序列化方法 */
    public override func serialize(): DataModel {
        return DataModelStruct().add(field<Int64>("_numerator", _numerator)).add(field<Int64>("_denominator", _denominator))
    }

    /* 实现反序列化方法 */
    public static func deserialize(dm: DataModel): Rational {
        let dms = match (dm) {
            case data: DataModelStruct => data
            case _ => throw Exception("this data is not DataModelStruct")
        }
        let result = Rational(0,0)
        result._numerator = Int64.deserialize(dms.get("_numerator"))
        result._denominator = Int64.deserialize(dms.get("_denominator"))
        return result
    }


    /**
     * Compares two {@link Rational} instances, returning true if they are mathematically
     * equivalent (in consistence with {@link Rational#equals(Object)} method).
     *
     * @param that the {@link Rational} to compare this instance to.
     * @return the value {@code 0} if this {@link Rational} is
     *         equal to the argument {@link Rational} mathematically; a value less
     *         than {@code 0} if this {@link Rational} is less
     *         than the argument {@link Rational}; and a value greater
     *         than {@code 0} if this {@link Rational} is greater than the argument
     *         {@link Rational}.
     */
    public override func compare(that: Rational): Ordering {
        let res = this.doubleValue().compare(that.doubleValue())
        return res
    }

    public func equals(other: Rational): Bool {
        return other.doubleValue() == doubleValue()
    }

    /**
     * Indicates whether this instance and <code>other</code> have identical
     * Numerator and Denominator.
     * <p>
     * For example, 1/2 is not equal to 10/20 by this method.
     * Similarly, 1/0 is not equal to 100/0 by this method.
     * To test numerically equivalence, use Equals(Rational).</p>
     *
     * @param other The rational value to compare with
     */
    public func equalsExact(other: Rational): Bool {
        let thisNum = getNumerator();
        let thisDen = getDenominator();
        let otherNum = other.getNumerator();
        let otherDen = other.getDenominator();
        return thisDen == otherDen && thisNum == otherNum;
    }

    public operator func == (that: Rational): Bool {
        return this.doubleValue() == that.doubleValue()
    }

     public operator func != (that: Rational): Bool {
        return this.doubleValue() != that.doubleValue()
    }

    public func getSimplifiedInstance(): Rational {
        var n = _numerator
        var d = _denominator
        if (d < 0) {
            n = -n
            d = -d
        }
        let gcd = GCD(n, d)
        return Rational(n / gcd, d / gcd)
    }

    private static func GCD(a: Int64, b: Int64): Int64 {
        var tempa = a
        var tempb = b
        if (tempa < 0) {
            tempa = -tempa
        }
        if (tempb < 0) {
            tempb = -tempb
        }
        while (tempa != 0 && tempb != 0) {
            if (tempa > tempb) {
                tempa = tempa % tempb
            } else {
                tempb = tempb % tempa
            }
        }
        return if (tempa == 0) { tempb } else { tempa }
    }
}
