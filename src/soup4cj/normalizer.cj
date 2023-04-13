package soup4cj

/*
 * Util methods for normalizing strings. Jsoup internal use only, please don't depend on this API.
 */
class Normalizer {
    /*
     * Drops the input string to lower case.
     */
    static func lowerCase(input: String): String {
        return input.toLower()
    }

    /*
     * Lower-cases and trims the input string.
     */
    static func normalize(input: String): String {
        return lowerCase(input).trim()
    }

    /*
     * If a string literal, just lower case the string; otherwise lower-case and trim.
     */
    static func normalize(input: String, isStringLiteral: Bool): String {
        if (isStringLiteral) {
            return lowerCase(input)
        } else {
            return normalize(input)
        }
    }
}
