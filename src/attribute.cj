package soup4cj

/*
 * A single key + value attribute. (Only used for presentation.)
 */
public class Attribute <: Hashable & Equatable<Attribute> & ToString {
    private static let booleanAttributes: Array<String> = [
        "allowfullscreen",
        "async",
        "autofocus",
        "checked",
        "compact",
        "declare",
        "default",
        "defer",
        "disabled",
        "formnovalidate",
        "hidden",
        "inert",
        "ismap",
        "itemscope",
        "multiple",
        "muted",
        "nohref",
        "noresize",
        "noshade",
        "novalidate",
        "nowrap",
        "open",
        "readonly",
        "required",
        "reversed",
        "seamless",
        "selected",
        "sortable",
        "truespeed",
        "typemustmatch"
    ]

    private static let xmlKeyValid: Regex = Regex("[a-zA-Z_:][-a-zA-Z0-9_:.]*")

    private static let xmlKeyReplace: Regex = Regex("[^-a-zA-Z0-9_:.]")

    private static let htmlKeyValid: Regex = Regex("[^\\x00-\\x1f\\x7f-\\x9f \"'/=]+")

    private static let htmlKeyReplace: Regex = Regex("[\\x00-\\x1f\\x7f-\\x9f \"'/=]")

    private var key: String

    private var valValue: ?String

    // used to update the holding Attributes when the key / value is changed via this interface
    public var parent: ?Attributes

    /*
     * Create a new attribute from unencoded (raw) key and value.
     *
     * @param key attribute key; case is preserved.
     * @param value attribute value (may be null)
     */
    public init(key: String, value: ?String) {
        this(key, value, None)
    }

    /*
     * Create a new attribute from unencoded (raw) key and value.
     *
     * @param key attribute key; case is preserved.
     * @param val attribute value (may be null)
     * @param parent the containing Attributes (this Attribute is not automatically added to said Attributes)
     */
    init(key: String, val: ?String, parent: ?Attributes) {
        var keyTrim: String = key.trim()

        // trimming could potentially make empty, so validate here
        Validate.notEmpty(keyTrim)
        this.key = keyTrim
        this.valValue = val
        this.parent = parent
    }

    /*
     * Get the attribute key.
     *
     * @return the attribute key
     */
    public func getKey(): String {
        return key
    }

    /*
     * Check if this Attribute has a value. Set boolean attributes have no value.
     *
     * @return if this is a boolean attribute / attribute without a value
     */
    public func hasDeclaredValue(): Bool {
        return valValue != None
    }

    public override func toString(): String {
        // TODO
        return ""
    }

    public func equals(o: ?Attribute): Bool {
        // note parent not considered
        return match (o) {
            case None => false
            case Some(v) => this == v
        }
    }

    @overflowWrapping
    public override func hashCode(): Int64 {
        // note parent not considered
        return match (valValue) {
            case None => 31 * key.hashCode()
            case Some(v) => 31 * key.hashCode() + v.hashCode()
        }
    }

    func clone(): Attribute {
        var attribute: Attribute = this
        return attribute
    }

    public operator func !=(that: Attribute): Bool {
        return !(this == that)
    }

    public operator func ==(that: Attribute): Bool {
        if (refEq(this, that)) {
            return true
        }
        if (key != that.key) {
            return false
        }
        return valValue == that.valValue
    }
}
