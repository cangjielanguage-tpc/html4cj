package soup4cj

enum QuirksMode <: Equatable<QuirksMode> {
    | noQuirks
    | quirks
    | limitedQuirks

    public operator func ==(that: QuirksMode): Bool {
        match ((this, that)) {
            case (noQuirks, noQuirks) => true
            case (quirks, quirks) => true
            case (limitedQuirks, limitedQuirks) => true
            case _ => false
        }
    }

    public operator func !=(that: QuirksMode): Bool {
        return !(this == that)
    }
}

enum Syntax <: Equatable<Syntax> {
    | html
    | xml

    public operator func ==(that: Syntax): Bool {
        match ((this, that)) {
            case (html, html) => true
            case (xml, xml) => true
            case _ => false
        }
    }

    public operator func !=(that: Syntax): Bool {
        return !(this == that)
    }
}
