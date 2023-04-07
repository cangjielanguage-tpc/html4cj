package soup4cj

enum CoreCharset {
    | ascii
    | utf
    | fallback

    static func byName(name: String): CoreCharset {
        if (name.equals("US-ASCII")) {
            return CoreCharset.ascii
        }
        if (name.startsWith("UTF-")) {
            // covers UTF-8, UTF-16, et al
            return CoreCharset.utf
        }
        return CoreCharset.fallback
    }
}
