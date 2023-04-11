package soup4cj

/*
 * The attributes of an Element.
 */
public class Attributes <: Hashable & Equatable<Attributes> & ToString {
    // The Attributes object is only created on the first use of an attribute; the Element will just have a null
    // Attribute slot otherwise
    protected static let dataPrefix: String = "data-"

    // Indicates a jsoup internal key. Can't be set via HTML. (It could be set via accessor, but not too worried about
    // that. Suppressed from list, iter.
    static let InternalPrefix: Char = '/'

    // sampling found mean count when attrs present = 1.49; 1.08 overall. 2.6:1 don't have any attrs.
    private static let InitialCapacity: Int64 = 3

    // manages the key/val arrays
    private static let GrowthFactor: Int64 = 2

    static let NotFound: Int64 = -1

    private static let EmptyString: String = ""

    // the number of instance fields is kept as low as possible giving an object size of 24 bytes
    // number of slots used (not total capacity, which is keys.length)
    private var length: Int64 = 0

    var keys: Array<String> = Array<String>(InitialCapacity, item: "")

    // Genericish: all non-internal attribute values must be Strings and are cast on access.
    var vals: Array<?Any> = Array<?Any>(InitialCapacity, item: Option<Any>.None)

    /*
     * check there's room for more
     *
     * @param minNewSize min Size
     */
    private func checkCapacity(minNewSize: Int64): Unit {
        Validate.isTrue(minNewSize >= length)
        var curCap: Int64 = keys.size
        if (curCap >= minNewSize) {
            return
        }
        var newCap: Int64
        if (curCap >= InitialCapacity) {
            newCap = length * GrowthFactor
        } else {
            newCap = InitialCapacity
        }
        if (minNewSize > newCap) {
            newCap = minNewSize
        }
        if (newCap > keys.size) {
            var keysNew: Array<String> = Array<String>(newCap, item: "")
            var valsNew: Array<?Any> = Array<?Any>(newCap, item: Option<Any>.None)
            keys.copyTo(keysNew, 0, 0, keys.size)
            vals.copyTo(valsNew, 0, 0, keys.size)
            keys = keysNew
            vals = valsNew
        } else {
            var keysNew: Array<String> = Array<String>(keys.size, item: "")
            var valsNew: Array<?Any> = Array<?Any>(vals.size, item: Option<Any>.None)
            keys.copyTo(keysNew, 0, 0, keys.size)
            vals.copyTo(valsNew, 0, 0, vals.size)
            keys = keysNew
            vals = valsNew
        }
    }

    func indexOfKey(key: String): Int64 {
        for (i in 0..length) {
            if (key.equals(keys[i])) {
                return i
            }
        }
        return NotFound
    }

    private func indexOfKeyIgnoreCase(key: String): Int64 {
        for (i in 0..length) {
            if (key.equalsIgnoreCase(keys[i])) {
                return i
            }
        }
        return NotFound
    }

    /*
     * we track boolean attributes as null in values - they're just keys. so returns empty for consumers
     * casts to String, so only for non-internal attributes
     *
     * @param obj obj
     * @return string
     */
    static func checkNotNull<T>(obj: ?T): String {
        return match (obj) {
            case Some(v: String) => v
            case _ => EmptyString
        }
    }

    /*
     * Get an attribute's value by case-insensitive key
     *
     * @param key the attribute name
     * @return the first matching attribute value if set; or empty string if not set (ora boolean attribute).
     */
    public func getIgnoreCase(key: String): String {
        var i: Int64 = indexOfKeyIgnoreCase(key)
        if (i == NotFound) {
            return EmptyString
        } else {
            return checkNotNull(vals[i])
        }
    }

    public override func toString(): String {
        // TODO
        return ""
    }

    /*
     * Calculates the hashcode of these attributes, by iterating all attributes and summing their hashcodes.
     *
     * @return calculated hashcode
     */
    @overflowWrapping
    public override func hashCode(): Int64 {
        var result: Int64 = length
        result = 31 * result + hashCodeString(keys)
        result = 31 * result + hashCodeValue(vals)
        return result
    }

    @overflowWrapping
    private func hashCodeString(code: Array<String>): Int64 {
        var result: Int64 = 1
        for (element in code) {
            result = 31 * result + element.hashCode()
        }
        return result
    }

    @overflowWrapping
    private func hashCodeValue(code: Array<?Any>): Int64 {
        var result: Int64 = 1
        for (element in code) {
            result = 31 * result + match (element) {
                case Some(v: Hashable) => v.hashCode()
                case _ => 0
            }
        }
        return result
    }

    public operator func !=(that: Attributes): Bool {
        return !(this == that)
    }

    public operator func ==(that: Attributes): Bool {
        if (refEq(this, that)) {
            return true
        }
        if (length != that.length) {
            return false
        }
        for (i in 0..length) {
            var key: String = keys[i]
            var thatI: Int64 = that.indexOfKey(key)
            if (thatI == NotFound) {
                return false
            }
            match ((vals[i], that.vals[thatI])) {
                case (None, None) => ()
                case (Some(a: ToString), Some(b: ToString)) =>
                    if (a.toString() != b.toString()) {
                        return false
                    }
                case (Some(a: Object), Some(b: Object)) =>
                    if (!refEq(a, b)) {
                        return false
                    }
                case _ => return false
            }
        }
        return true
    }
}
