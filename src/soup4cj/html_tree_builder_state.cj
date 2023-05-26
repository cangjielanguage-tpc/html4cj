package soup4cj

/*
 * The Tree Builder's current state. Each state embodies the processing for the state, and transitions to other states.
 */
abstract class HtmlTreeBuilderState <: ToString {
    protected static let nullString: String = "\u{0}"

    static let Initial = Initial()
    static let BeforeHtml = BeforeHtml()
    static let BeforeHead = BeforeHead()
    static let InHead = InHead()
    static let InHeadNoscript = InHeadNoscript()
    static let AfterHead = AfterHead()
    static let InBody = InBody()
    static let Text = Text()
    static let InTable = InTable()
    static let InTableText = InTableText()
    static let InCaption = InCaption()
    static let InColumnGroup = InColumnGroup()
    static let InTableBody = InTableBody()
    static let InRow = InRow()
    static let InCell = InCell()
    static let InSelect = InSelect()
    static let InSelectInTable = InSelectInTable()
    static let InTemplate = InTemplate()
    static let AfterBody = AfterBody()
    static let InFrameset = InFrameset()
    static let AfterFrameset = AfterFrameset()
    static let AfterAfterBody = AfterAfterBody()
    static let AfterAfterFrameset = AfterAfterFrameset()
    static let ForeignContent = ForeignContent()

    protected func process(t: Token, tb: HtmlTreeBuilder): Bool

    protected static func isWhitespace(t: Token): Bool {
        if (t.isCharacter()) {
            let data = t.asCharacter().getData()
            return StringUtil.isBlank(data)
        }
        return false
    }

    protected static func isWhitespace(data: String): Bool {
        return StringUtil.isBlank(data)
    }

    protected static func handleRcData(startTag: StartTagToken, tb: HtmlTreeBuilder): Unit {
        tb.tokeniser?.transition(TokeniserState.Rcdata)
        tb.markInsertionMode()
        tb.transition(Text)
        tb.insert(startTag)
    }

    protected static func handleRawtext(startTag: StartTagToken, tb: HtmlTreeBuilder): Unit {
        tb.tokeniser?.transition(TokeniserState.Rawtext)
        tb.markInsertionMode()
        tb.transition(Text)
        tb.insert(startTag)
    }
}

// lists of tags to search through
class Constants {
    static let InHeadEmpty: Array<String> = ["base", "basefont", "bgsound", "command", "link"]
    static let InHeadRaw: Array<String> = ["noframes", "style"]
    static let InHeadEnd: Array<String> = ["body", "br", "html"]
    static let AfterHeadBody: Array<String> = ["body", "br", "html"]
    static let BeforeHtmlToHead: Array<String> = ["body", "br", "head", "html"]
    static let InHeadNoScriptHead: Array<String> = ["basefont", "bgsound", "link", "meta", "noframes", "style"]
    static let InBodyStartToHead: Array<String> = [
        "base",
        "basefont",
        "bgsound",
        "command",
        "link",
        "meta",
        "noframes",
        "script",
        "style",
        "template",
        "title"
    ]
    static let InBodyStartPClosers: Array<String> = [
        "address",
        "article",
        "aside",
        "blockquote",
        "center",
        "details",
        "dir",
        "div",
        "dl",
        "fieldset",
        "figcaption",
        "figure",
        "footer",
        "header",
        "hgroup",
        "menu",
        "nav",
        "ol",
        "p",
        "section",
        "summary",
        "ul"
    ]
    static let Headings: Array<String> = ["h1", "h2", "h3", "h4", "h5", "h6"]
    static let InBodyStartLiBreakers: Array<String> = ["address", "div", "p"]
    static let DdDt: Array<String> = ["dd", "dt"]
    static let InBodyStartApplets: Array<String> = ["applet", "marquee", "object"]
    static let InBodyStartMedia: Array<String> = ["param", "source", "track"]
    static let InBodyStartInputAttribs: Array<String> = ["action", "name", "prompt"]
    static let InBodyStartDrop: Array<String> = [
        "caption",
        "col",
        "colgroup",
        "frame",
        "head",
        "tbody",
        "td",
        "tfoot",
        "th",
        "thead",
        "tr"
    ]
    static let InBodyEndClosers: Array<String> = [
        "address",
        "article",
        "aside",
        "blockquote",
        "button",
        "center",
        "details",
        "dir",
        "div",
        "dl",
        "fieldset",
        "figcaption",
        "figure",
        "footer",
        "header",
        "hgroup",
        "listing",
        "menu",
        "nav",
        "ol",
        "pre",
        "section",
        "summary",
        "ul"
    ]
    static let InBodyEndAdoptionFormatters: Array<String> = [
        "a",
        "b",
        "big",
        "code",
        "em",
        "font",
        "i",
        "nobr",
        "s",
        "small",
        "strike",
        "strong",
        "tt",
        "u"
    ]
    static let InBodyEndTableFosters: Array<String> = ["table", "tbody", "tfoot", "thead", "tr"]
    static let InTableToBody: Array<String> = ["tbody", "tfoot", "thead"]
    static let InTableAddBody: Array<String> = ["td", "th", "tr"]
    static let InTableToHead: Array<String> = ["script", "style", "template"]
    static let InCellNames: Array<String> = ["td", "th"]
    static let InCellBody: Array<String> = ["body", "caption", "col", "colgroup", "html"]
    static let InCellTable: Array<String> = ["table", "tbody", "tfoot", "thead", "tr"]
    static let InCellCol: Array<String> = ["caption", "col", "colgroup", "tbody", "td", "tfoot", "th", "thead", "tr"]
    static let InTableEndErr: Array<String> = [
        "body",
        "caption",
        "col",
        "colgroup",
        "html",
        "tbody",
        "td",
        "tfoot",
        "th",
        "thead",
        "tr"
    ]
    static let InTableFoster: Array<String> = ["table", "tbody", "tfoot", "thead", "tr"]
    static let InTableBodyExit: Array<String> = ["caption", "col", "colgroup", "tbody", "tfoot", "thead"]
    static let InTableBodyEndIgnore: Array<String> = ["body", "caption", "col", "colgroup", "html", "td", "th", "tr"]
    static let InRowMissing: Array<String> = ["caption", "col", "colgroup", "tbody", "tfoot", "thead", "tr"]
    static let InRowIgnore: Array<String> = ["body", "caption", "col", "colgroup", "html", "td", "th"]
    static let InSelectEnd: Array<String> = ["input", "keygen", "textarea"]
    static let InSelectTableEnd: Array<String> = ["caption", "table", "tbody", "td", "tfoot", "th", "thead", "tr"]
    static let InTableEndIgnore: Array<String> = ["tbody", "tfoot", "thead"]
    static let InHeadNoscriptIgnore: Array<String> = ["head", "noscript"]
    static let InCaptionIgnore: Array<String> = [
        "body",
        "col",
        "colgroup",
        "html",
        "tbody",
        "td",
        "tfoot",
        "th",
        "thead",
        "tr"
    ]
    static let InTemplateToHead: Array<String> = [
        "base",
        "basefont",
        "bgsound",
        "link",
        "meta",
        "noframes",
        "script",
        "style",
        "template",
        "title"
    ]
    static let InTemplateToTable: Array<String> = ["caption", "colgroup", "tbody", "tfoot", "thead"]
}
let inSorted = StringUtil.inSorted
class Initial <: HtmlTreeBuilderState {
    public func toString() {
        "Initial"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (isWhitespace(t)) {
            return true // ignore whitespace until we get the first content
        } else if (t.isComment()) {
            tb.insert(t.asComment())
        } else if (t.isDoctype()) {
            let d = t.asDoctype()
            let doctype = DocumentType(
                tb.settings().normalizeTag(d.getName()),
                d.getPublicIdentifier(),
                d.getSystemIdentifier()
            )
            doctype.setPubSysKey(d.getPubSysKey())
            tb.getDocument().appendChild(doctype)
            tb.onNodeInserted(doctype, t)
            if (d.isForceQuirks()) {
                tb.getDocument().quirksMode(QuirksMode.quirks)
            }
            tb.transition(BeforeHtml)
        } else {
            tb.transition(BeforeHtml)
            return tb.process(t) // re-process token
        }
        return true
    }
}
class BeforeHtml <: HtmlTreeBuilderState {
    public func toString() {
        "BeforeHtml"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (t.isDoctype()) {
            tb.error(this)
            return false
        } else if (t.isComment()) {
            tb.insert(t.asComment())
        } else if (isWhitespace(t)) {
            tb.insert(t.asCharacter()) // out of spec - include whitespace
        } else if (t.isStartTag() && t.asStartTag().normalName().equals("html")) {
            tb.insert(t.asStartTag())
            tb.transition(BeforeHead)
        } else if (t.isEndTag() && (inSorted(t.asEndTag().normalName(), Constants.BeforeHtmlToHead))) {
            return anythingElse(t, tb)
        } else if (t.isEndTag()) {
            tb.error(this)
            return false
        } else {
            return anythingElse(t, tb)
        }
        return true
    }

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {
        tb.insertStartTag("html")
        tb.transition(BeforeHead)
        return tb.process(t)
    }
}
class BeforeHead <: HtmlTreeBuilderState {
    public func toString() {
        "BeforeHead"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (isWhitespace(t)) {
            tb.insert(t.asCharacter()) // out of spec - include whitespace
        } else if (t.isComment()) {
            tb.insert(t.asComment())
        } else if (t.isDoctype()) {
            tb.error(this)
            return false
        } else if (t.isStartTag() && t.asStartTag().normalName().equals("html")) {
            return InBody.process(t, tb) // does not transition
        } else if (t.isStartTag() && t.asStartTag().normalName().equals("head")) {
            let head = tb.insert(t.asStartTag())
            tb.setHeadElement(head)
            tb.transition(InHead)
        } else if (t.isEndTag() && (inSorted(t.asEndTag().normalName(), Constants.BeforeHtmlToHead))) {
            tb.processStartTag("head")
            return tb.process(t)
        } else if (t.isEndTag()) {
            tb.error(this)
            return false
        } else {
            tb.processStartTag("head")
            return tb.process(t)
        }
        return true
    }
}
class InHead <: HtmlTreeBuilderState {
    public func toString() {
        "InHead"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (isWhitespace(t)) {
            tb.insert(t.asCharacter()) // out of spec - include whitespace
            return true
        }
        match (t.typ) {
            case Some(Comment) => tb.insert(t.asComment())
            case Some(Doctype) =>
                tb.error(this)
                return false
            case Some(StartTag) =>
                let start = t.asStartTag()
                let name = start.normalName()
                if (name.equals("html")) {
                    return InBody.process(t, tb)
                } else if (inSorted(name, Constants.InHeadEmpty)) {
                    let el = tb.insertEmpty(start)

                    // jsoup special: update base the first time it is seen
                    if (name.equals("base") && el.hasAttr("href")) {
                        tb.maybeSetBaseUri(el)
                    }
                } else if (name.equals("meta")) {
                    tb.insertEmpty(start)
                } else if (name.equals("title")) {
                    handleRcData(start, tb)
                } else if (inSorted(name, Constants.InHeadRaw)) {
                    handleRawtext(start, tb)
                } else if (name.equals("noscript")) {
                    // else if noscript && scripting flag = true: rawtext (jsoup doesn't run script, to handle as noscript)
                    tb.insert(start)
                    tb.transition(InHeadNoscript)
                } else if (name.equals("script")) {
                    // skips some script rules as won't execute them
                    tb.tokeniser?.transition(TokeniserState.ScriptData)
                    tb.markInsertionMode()
                    tb.transition(Text)
                    tb.insert(start)
                } else if (name.equals("head")) {
                    tb.error(this)
                    return false
                } else if (name.equals("template")) {
                    tb.insert(start)
                    tb.insertMarkerToFormattingElements()
                    tb.framesetOk(false)
                    tb.transition(InTemplate)
                    tb.pushTemplateMode(InTemplate)
                } else {
                    return anythingElse(t, tb)
                }
            case Some(EndTag) =>
                let end = t.asEndTag()
                let name = end.normalName()
                if (name.equals("head")) {
                    tb.pop()
                    tb.transition(AfterHead)
                } else if (inSorted(name, Constants.InHeadEnd)) {
                    return anythingElse(t, tb)
                } else if (name.equals("template")) {
                    if (!tb.onStack(name)) {
                        tb.error(this)
                    } else {
                        tb.generateImpliedEndTags(true)
                        if (!name.equals(tb.currentElement().normalName())) {
                            tb.error(this)
                        }
                        tb.popStackToClose(name)
                        tb.clearFormattingElementsToLastMarker()
                        tb.popTemplateMode()
                        tb.resetInsertionMode()
                    }
                } else {
                    tb.error(this)
                    return false
                }

            case _ => return anythingElse(t, tb)
        }
        return true
    }

    private func anythingElse(t: Token, tb: TreeBuilder): Bool {
        tb.processEndTag("head")
        return tb.process(t)
    }
}
class InHeadNoscript <: HtmlTreeBuilderState {
    public func toString() {
        "InHeadNoscript"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (t.isDoctype()) {
            tb.error(this)
        } else if (t.isStartTag() && t.asStartTag().normalName().equals("html")) {
            return tb.process(t, InBody)
        } else if (t.isEndTag() && t.asEndTag().normalName().equals("noscript")) {
            tb.pop()
            tb.transition(InHead)
        } else if (isWhitespace(t) || t.isComment() || (t.isStartTag() && inSorted(
            t.asStartTag().normalName(),
            Constants.InHeadNoScriptHead
        ))) {
            return tb.process(t, InHead)
        } else if (t.isEndTag() && t.asEndTag().normalName().equals("br")) {
            return anythingElse(t, tb)
        } else if ((t.isStartTag() && inSorted(t.asStartTag().normalName(), Constants.InHeadNoscriptIgnore)) ||
            t.isEndTag()) {
            tb.error(this)
            return false
        } else {
            return anythingElse(t, tb)
        }
        return true
    }

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {
        // note that this deviates from spec, which is to pop out of noscript and reprocess in head
        // allows content to be inserted as data
        tb.error(this)
        tb.insert(CharacterToken().data(t.toString()))
        return true
    }
}
class AfterHead <: HtmlTreeBuilderState {
    public func toString() {
        "AfterHead"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (isWhitespace(t)) {
            tb.insert(t.asCharacter())
        } else if (t.isComment()) {
            tb.insert(t.asComment())
        } else if (t.isDoctype()) {
            tb.error(this)
        } else if (t.isStartTag()) {
            let startTag = t.asStartTag()
            let name = startTag.normalName()
            if (name.equals("html")) {
                return tb.process(t, InBody)
            } else if (name.equals("body")) {
                tb.insert(startTag)
                tb.framesetOk(false)
                tb.transition(InBody)
            } else if (name.equals("frameset")) {
                tb.insert(startTag)
                tb.transition(InFrameset)
            } else if (inSorted(name, Constants.InBodyStartToHead)) {
                tb.error(this)
                let head = tb.getHeadElement()
                tb.push(head)
                tb.process(t, InHead)
                tb.removeFromStack(head)
            } else if (name.equals("head")) {
                tb.error(this)
                return false
            } else {
                anythingElse(t, tb)
            }
        } else if (t.isEndTag()) {
            let name = t.asEndTag().normalName()
            if (inSorted(name, Constants.AfterHeadBody)) {
                anythingElse(t, tb)
            } else if (name.equals("template")) {
                tb.process(t, InHead)
            } else {
                tb.error(this)
                return false
            }
        } else {
            anythingElse(t, tb)
        }
        return true
    }

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {
        tb.processStartTag("body")
        tb.framesetOk(true)
        return tb.process(t)
    }
}
class InBody <: HtmlTreeBuilderState {
    public func toString() {
        "InBody"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        match (t.typ) {
            case Some(Character) =>
                let c = t.asCharacter()
                if (c.getData().equals(nullString)) {
                    tb.error(this)
                    return false
                } else if (tb.framesetOk() && isWhitespace(c)) { // don't check if whitespace if frames already closed
                    tb.reconstructFormattingElements()
                    tb.insert(c)
                } else {
                    tb.reconstructFormattingElements()
                    tb.insert(c)
                    tb.framesetOk(false)
                }
            case Some(Comment) => tb.insert(t.asComment())
            case Some(Doctype) =>
                tb.error(this)
                return false
            case Some(StartTag) => return inBodyStartTag(t, tb)
            case Some(EndTag) => return inBodyEndTag(t, tb)
            case Some(EOF) =>
                if (tb.templateModeSize() > 0) {
                    return tb.process(t, InTemplate)
                }

            // stop parsing
            case _ => ()
        }
        return true
    }

    private func inBodyStartTag(t: Token, tb: HtmlTreeBuilder): Bool {
        let startTag = t.asStartTag()
        let name = startTag.normalName()
        var stack: ArrayList<Element>
        var el: Element

        match (name) {
            case "a" =>
                if (tb.getActiveFormattingElement("a").notNone()) {
                    tb.error(this)
                    tb.processEndTag("a")

                    // still on stack?
                    let remainingA = tb.getFromStack("a")
                    if (remainingA.notNone()) {
                        tb.removeFromActiveFormattingElements(remainingA())
                        tb.removeFromStack(remainingA())
                    }
                }
                tb.reconstructFormattingElements()
                el = tb.insert(startTag)
                tb.pushActiveFormattingElements(el)
            case "span" =>
                // same as final else, but short circuits lots of checks
                tb.reconstructFormattingElements()
                tb.insert(startTag)

            case "li" =>
                tb.framesetOk(false)
                stack = tb.getStack()
                for (i in stack.size - 1..=0 : -1) {
                    el = stack[i]
                    if (el.normalName().equals("li")) {
                        tb.processEndTag("li")
                        break
                    }
                    if (tb.isSpecial(el) && !inSorted(el.normalName(), Constants.InBodyStartLiBreakers)) {
                        break
                    }
                }
                if (tb.inButtonScope("p")) {
                    tb.processEndTag("p")
                }
                tb.insert(startTag)

            case "html" =>
                tb.error(this)
                if (tb.onStack("template")) {
                    return false
                } // ignore

                // otherwise, merge attributes onto real html (if present)
                stack = tb.getStack()
                if (stack.size > 0) {
                    let html = tb.getStack()[0]
                    if (startTag.hasAttributes()) {
                        for (attribute in startTag.attributes()) {
                            if (!html.hasAttr(attribute.getKey())) {
                                html.attributes().put(attribute)
                            }
                        }
                    }
                }

            case "body" =>
                tb.error(this)
                stack = tb.getStack()
                if (stack.size == 1 || (stack.size > 2 && !stack[1].normalName().equals("body")) || tb.onStack(
                    "template")) {
                    // only in fragment case
                    return false // ignore
                } else {
                    tb.framesetOk(false)

                    // will be on stack if this is a nested body. won't be if closed (which is a variance from spec, which leaves it on)
                    var body: ?Element
                    if (startTag.hasAttributes()) { // we only ever put one body on stack
                        body = tb.getFromStack("body")
                        if (body.notNone()) {
                            for (attribute in startTag.attributes()) {
                                if (!body().hasAttr(attribute.getKey())) {
                                    body().attributes().put(attribute)
                                }
                            }
                        }
                    }
                }

            case "frameset" =>
                tb.error(this)
                stack = tb.getStack()
                if (stack.size == 1 || (stack.size > 2 && !stack[1].normalName().equals("body"))) {
                    // only in fragment case
                    return false // ignore
                } else if (!tb.framesetOk()) {
                    return false // ignore frameset
                } else {
                    let second = stack[1]
                    if (second.parent().notNone()) {
                        second.remove()
                    }

                    // pop up to html element
                    while (stack.size > 1) {
                        stack.remove(stack.size - 1)
                    }
                    tb.insert(startTag)
                    tb.transition(InFrameset)
                }

            case "form" =>
                if (tb.getFormElement().notNone() && !tb.onStack("template")) {
                    tb.error(this)
                    return false
                }
                if (tb.inButtonScope("p")) {
                    tb.closeElement("p")
                }
                tb.insertForm(startTag, true, true) // won't associate to any template

            case "plaintext" =>
                if (tb.inButtonScope("p")) {
                    tb.processEndTag("p")
                }
                tb.insert(startTag)
                tb.tokeniser?.transition(TokeniserState.PLAINTEXT) // once in, never gets out

            case "button" =>
                if (tb.inButtonScope("button")) {
                    // close and reprocess
                    tb.error(this)
                    tb.processEndTag("button")
                    tb.process(startTag)
                } else {
                    tb.reconstructFormattingElements()
                    tb.insert(startTag)
                    tb.framesetOk(false)
                }

            case "nobr" =>
                tb.reconstructFormattingElements()
                if (tb.inScope("nobr")) {
                    tb.error(this)
                    tb.processEndTag("nobr")
                    tb.reconstructFormattingElements()
                }
                el = tb.insert(startTag)
                tb.pushActiveFormattingElements(el)

            case "table" =>
                let isquirks = match (tb.getDocument().quirksMode()) {
                    case QuirksMode.quirks => true
                    case _ => false
                }
                if (!isquirks && tb.inButtonScope("p")) {
                    tb.processEndTag("p")
                }
                tb.insert(startTag)
                tb.framesetOk(false)
                tb.transition(InTable)

            case "input" =>
                tb.reconstructFormattingElements()
                el = tb.insertEmpty(startTag)
                if (!el.attr("type").equalsIgnoreCase("hidden")) {
                    tb.framesetOk(false)
                }

            case "hr" =>
                if (tb.inButtonScope("p")) {
                    tb.processEndTag("p")
                }
                tb.insertEmpty(startTag)
                tb.framesetOk(false)

            case "image" =>
                if (tb.getFromStack("svg").isNone()) {
                    return tb.process(startTag.name("img")) // change <image> to <img>, unless in svg
                } else {
                    tb.insert(startTag)
                }

            case "isindex" =>
                // how much do we care about the early 90s?
                tb.error(this)
                if (tb.getFormElement().notNone()) {
                    return false
                }

                tb.processStartTag("form")
                if (startTag.hasAttribute("action")) {
                    let form = tb.getFormElement()
                    if (form.notNone() && startTag.hasAttribute("action")) {
                        let action = startTag.attributes().get("action")
                        form().attributes().put("action", action) // always LC, so don't need to scan up for ownerdoc
                    }
                }
                tb.processStartTag("hr")
                tb.processStartTag("label")

                // hope you like english.
                let prompt = if (startTag.hasAttribute("prompt")) {
                    startTag.attributes().get("prompt")
                } else {
                    "This is a searchable index. Enter search keywords: "
                }

                tb.process(CharacterToken().data(prompt))

                // input
                let inputAttribs = Attributes()
                if (startTag.hasAttributes()) {
                    for (attr in startTag.attributes()) {
                        if (!inSorted(attr.getKey(), Constants.InBodyStartInputAttribs)) {
                            inputAttribs.put(attr)
                        }
                    }
                }
                inputAttribs.put("name", "isindex")
                tb.processStartTag("input", inputAttribs)
                tb.processEndTag("label")
                tb.processStartTag("hr")
                tb.processEndTag("form")

            case "textarea" =>
                tb.insert(startTag)
                if (!startTag.isSelfClosing()) {
                    tb.tokeniser().transition(TokeniserState.Rcdata)
                    tb.markInsertionMode()
                    tb.framesetOk(false)
                    tb.transition(Text)
                }

            case "xmp" =>
                if (tb.inButtonScope("p")) {
                    tb.processEndTag("p")
                }
                tb.reconstructFormattingElements()
                tb.framesetOk(false)
                handleRawtext(startTag, tb)

            case "iframe" =>
                tb.framesetOk(false)
                handleRawtext(startTag, tb)

            case "noembed" => // also handle noscript if script enabled
                handleRawtext(startTag, tb)

            case "select" =>
                tb.reconstructFormattingElements()
                tb.insert(startTag)
                tb.framesetOk(false)

                // don't change states if not added to the stack
                if (!startTag.selfClosing) {
                    let state = tb.state()
                    if (state.refEq(InTable) || state.refEq(InCaption) || state.refEq(InTableBody) || state.refEq(InRow)||
                        state.refEq(InCell)) {
                        tb.transition(InSelectInTable)
                    } else {
                        tb.transition(InSelect)
                    }
                }
            case "math" =>
                tb.reconstructFormattingElements()
                tb.insert(startTag)
            case "svg" =>
                tb.reconstructFormattingElements()
                tb.insert(startTag)

            // static let Headings:Array<String> = ["h1", "h2", "h3", "h4", "h5", "h6"]
            case "h1" | "h2" | "h3" | "h4" | "h5" | "h6" =>
                if (tb.inButtonScope("p")) {
                    tb.processEndTag("p")
                }
                if (inSorted(tb.currentElement().normalName(), Constants.Headings)) {
                    tb.error(this)
                    tb.pop()
                }
                tb.insert(startTag)

            // static let InBodyStartPreListing:Array<String> = ["listing", "pre"]
            case "pre" | "listing" =>
                if (tb.inButtonScope("p")) {
                    tb.processEndTag("p")
                }
                tb.insert(startTag)
                tb.reader?.matchConsume("\n") // ignore LF if next token
                tb.framesetOk(false)

            // static let DdDt:Array<String> = ["dd", "dt"]
            case "dd" | "dt" =>
                tb.framesetOk(false)
                stack = tb.getStack()
                let bottom = stack.size - 1
                let upper = if (bottom >= MaxStackScan) {
                    bottom - MaxStackScan
                } else {
                    0
                }
                for (i in bottom..=upper : -1) {
                    el = stack[i]
                    if (inSorted(el.normalName(), Constants.DdDt)) {
                        tb.processEndTag(el.normalName())
                        break
                    }
                    if (tb.isSpecial(el) && !inSorted(el.normalName(), Constants.InBodyStartLiBreakers)) {
                        break
                    }
                }
                if (tb.inButtonScope("p")) {
                    tb.processEndTag("p")
                }
                tb.insert(startTag)

            // static let InBodyStartOptions:Array<String> = ["optgroup", "option"]
            case "optgroup" | "option" =>
                if (tb.currentElementIs("option")) {
                    tb.processEndTag("option")
                }
                tb.reconstructFormattingElements()
                tb.insert(startTag)

            // static let InBodyStartRuby:Array<String> = ["rp", "rt"]
            case "rp" | "rt" =>
                if (tb.inScope("ruby")) {
                    tb.generateImpliedEndTags()
                    if (!tb.currentElementIs("ruby")) {
                        tb.error(this)
                        tb.popStackToBefore("ruby") // i.e. close up to but not include name
                    }
                    tb.insert(startTag)
                }

            // break
            // InBodyStartEmptyFormatters:
            case "area" | "br" | "embed" | "img" | "keygen" | "wbr" =>
                tb.reconstructFormattingElements()
                tb.insertEmpty(startTag)
                tb.framesetOk(false)

            // Formatters:
            case "b" | "big" | "code" | "em" | "font" | "i" | "s" | "small" | "strike" | "strong" | "tt" | "u" =>
                tb.reconstructFormattingElements()
                el = tb.insert(startTag)
                tb.pushActiveFormattingElements(el)
            case _ =>
                if (!Tag.checkKnownTag(name)) { // no special rules for custom tags
                    tb.insert(startTag)
                } else if (inSorted(name, Constants.InBodyStartPClosers)) {
                    if (tb.inButtonScope("p")) {
                        tb.processEndTag("p")
                    }
                    tb.insert(startTag)
                } else if (inSorted(name, Constants.InBodyStartToHead)) {
                    return tb.process(t, InHead)
                } else if (inSorted(name, Constants.InBodyStartApplets)) {
                    tb.reconstructFormattingElements()
                    tb.insert(startTag)
                    tb.insertMarkerToFormattingElements()
                    tb.framesetOk(false)
                } else if (inSorted(name, Constants.InBodyStartMedia)) {
                    tb.insertEmpty(startTag)
                } else if (inSorted(name, Constants.InBodyStartDrop)) {
                    tb.error(this)
                    return false
                } else {
                    tb.reconstructFormattingElements()
                    tb.insert(startTag)
                }
        }
        return true
    }
    private static let MaxStackScan: Int64 = 24 // used for DD / DT scan, prevents runaway

    private func inBodyEndTag(t: Token, tb: HtmlTreeBuilder): Bool {
        let endTag = t.asEndTag()
        let name = endTag.normalName()

        match (name) {
            case "template" => tb.process(t, InHead)
            case "sarcasm" | "span" => // same as final fall through, but saves short circuit
                return anyOtherEndTag(t, tb)
            case "li" =>
                if (!tb.inListItemScope(name)) {
                    tb.error(this)
                    return false
                } else {
                    tb.generateImpliedEndTags(name)
                    if (!tb.currentElementIs(name)) {
                        tb.error(this)
                    }
                    tb.popStackToClose(name)
                }
            case "body" =>
                if (!tb.inScope("body")) {
                    tb.error(this)
                    return false
                } else {
                    anyOtherEndTag(t, tb)
                    tb.transition(AfterBody)
                }
            case "html" =>
                let notIgnored = tb.processEndTag("body")
                if (notIgnored) {
                    return tb.process(endTag)
                }
            case "form" =>
                if (!tb.onStack("template")) {
                    let currentForm = tb.getFormElement()
                    tb.setFormElement(None)
                    if (currentForm.isNone() || !tb.inScope(name)) {
                        tb.error(this)
                        return false
                    }
                    tb.generateImpliedEndTags()
                    if (!tb.currentElementIs(name)) {
                        tb.error(this)
                    }

                    // remove currentForm from stack. will shift anything under up.
                    tb.removeFromStack(currentForm())
                } else { // template on stack
                    if (!tb.inScope(name)) {
                        tb.error(this)
                        return false
                    }
                    tb.generateImpliedEndTags()
                    if (!tb.currentElementIs(name)) {
                        tb.error(this)
                    }
                    tb.popStackToClose(name)
                }
            case "p" =>
                if (!tb.inButtonScope(name)) {
                    tb.error(this)
                    tb.processStartTag(name) // if no p to close, creates an empty <p></p>
                    return tb.process(endTag)
                } else {
                    tb.generateImpliedEndTags(name)
                    if (!tb.currentElementIs(name)) {
                        tb.error(this)
                    }
                    tb.popStackToClose(name)
                }
            case "dd" | "dt" =>
                if (!tb.inScope(name)) {
                    tb.error(this)
                    return false
                } else {
                    tb.generateImpliedEndTags(name)
                    if (!tb.currentElementIs(name)) {
                        tb.error(this)
                    }
                    tb.popStackToClose(name)
                }
            case "h1" | "h2" | "h3" | "h4" | "h5" | "h6" =>
                if (!tb.inScope(Constants.Headings)) {
                    tb.error(this)
                    return false
                } else {
                    tb.generateImpliedEndTags(name)
                    if (!tb.currentElementIs(name)) {
                        tb.error(this)
                    }
                    tb.popStackToClose(Constants.Headings)
                }
            case "br" =>
                tb.error(this)
                tb.processStartTag("br")
                return false
            case _ =>
                if (inSorted(name, Constants.InBodyEndAdoptionFormatters)) {
                    return inBodyEndTagAdoption(t, tb)
                } else if (inSorted(name, Constants.InBodyEndClosers)) {
                    if (!tb.inScope(name)) {
                        // nothing to close
                        tb.error(this)
                        return false
                    } else {
                        tb.generateImpliedEndTags()
                        if (!tb.currentElementIs(name)) {
                            tb.error(this)
                        }
                        tb.popStackToClose(name)
                    }
                } else if (inSorted(name, Constants.InBodyStartApplets)) {
                    if (!tb.inScope("name")) {
                        if (!tb.inScope(name)) {
                            tb.error(this)
                            return false
                        }
                        tb.generateImpliedEndTags()
                        if (!tb.currentElementIs(name)) {
                            tb.error(this)
                        }
                        tb.popStackToClose(name)
                        tb.clearFormattingElementsToLastMarker()
                    }
                } else {
                    return anyOtherEndTag(t, tb)
                }
        }
        return true
    }

    func anyOtherEndTag(t: Token, tb: HtmlTreeBuilder): Bool {
        let name: String = t.asEndTag().normalName() // case insensitive search - goal is to preserve output case, not for the parse to be case sensitive
        let stack: ArrayList<Element> = tb.getStack()

        // deviate from spec slightly to speed when super deeply nested
        let elFromStack = tb.getFromStack(name)
        if (elFromStack.isNone()) {
            tb.error(this)
            return false
        }

        for (pos in stack.size - 1..=0 : -1) {
            let node = stack[pos]
            if (node.normalName() == name) {
                tb.generateImpliedEndTags(name)
                if (!tb.currentElementIs(name)) {
                    tb.error(this)
                }
                tb.popStackToClose(name)
                break
            } else {
                if (tb.isSpecial(node)) {
                    tb.error(this)
                    return false
                }
            }
        }
        return true
    }

    // Adoption Agency Algorithm.
    private func inBodyEndTagAdoption(t: Token, tb: HtmlTreeBuilder): Bool {
        let endTag = t.asEndTag()
        let name = endTag.normalName()

        let stack: ArrayList<Element> = tb.getStack()
        var el: Element
        for (i in 0..8) {
            let formatEl = tb.getActiveFormattingElement(name)
            if (formatEl.isNone()) {
                return anyOtherEndTag(t, tb)
            } else if (!tb.onStack(formatEl())) {
                tb.error(this)
                tb.removeFromActiveFormattingElements(formatEl())
                return true
            } else if (!tb.inScope(formatEl().normalName())) {
                tb.error(this)
                return false
            } else if (!tb.currentElement().refEq(formatEl)) {
                tb.error(this)
            }
            var furthestBlock: ?Element = None
            var commonAncestor: ?Element = None
            var seenFormattingElement = false

            // the spec doesn't limit to < 64, but in degenerate cases (9000+ stack depth) this prevents run-aways
            let stackSize = stack.size
            var bookmark = -1
            for (si in 1..min(stackSize, 64)) {
                el = stack[si]
                if (el.refEq(formatEl)) {
                    commonAncestor = stack.get(si - 1)
                    seenFormattingElement = true

                    // Let a bookmark note the position of the formatting element in the list of active formatting elements relative to the elements on either side of it in the list.
                    bookmark = tb.positionOfElement(el)
                } else if (seenFormattingElement && tb.isSpecial(el)) {
                    furthestBlock = el
                    break
                }
            }
            if (furthestBlock.isNone()) {
                tb.popStackToClose(formatEl().normalName())
                tb.removeFromActiveFormattingElements(formatEl())
                return true
            }

            var node: ?Element = furthestBlock
            var lastNode: ?Element = furthestBlock
            for (j in 0..3) {
                if (tb.onStack(node())) {
                    node = tb.aboveOnStack(node())
                }
                if (!tb.isInActiveFormattingElements(node())) { // note no bookmark check
                    tb.removeFromStack(node())
                    continue
                } else if (node == formatEl) {
                    break
                }
                let replacement = Element(tb.tagFor(node().nodeName(), ParseSettings.preserveCase), tb.getBaseUri())

                // case will follow the original node (so honours ParseSettings)
                tb.replaceActiveFormattingElement(node(), replacement)
                tb.replaceOnStack(node(), replacement)
                node = replacement

                if (lastNode == furthestBlock) {
                    // move the aforementioned bookmark to be immediately after thenode in the list of active formatting elements.
                    // not getting how this bookmark both straddles the element above, but is inbetween here...
                    bookmark = tb.positionOfElement(node()) + 1
                }
                if (lastNode().parent().notNone()) {
                    lastNode?.remove()
                }
                node?.appendChild(lastNode())

                lastNode = node
            }

            if (commonAncestor.notNone()) { // safety check, but would be an error if null
                if (inSorted(commonAncestor().normalName(), Constants.InBodyEndTableFosters)) {
                    if (lastNode().parent().notNone()) {
                        lastNode?.remove()
                    }
                    tb.insertInFosterParent(lastNode())
                } else {
                    if (lastNode().parent().notNone()) {
                        lastNode?.remove()
                    }
                    commonAncestor?.appendChild(lastNode())
                }
            }

            let adopter: Element = Element(formatEl().tag(), tb.getBaseUri())
            adopter.attributes().addAll(formatEl().attributes())
            adopter.appendChildren(furthestBlock().childNodes())
            furthestBlock().appendChild(adopter)
            tb.removeFromActiveFormattingElements(formatEl())

            // insert theelement into the list of active formatting elements at the position of the aforementioned bookmark.
            tb.pushWithBookmark(adopter, bookmark)
            tb.removeFromStack(formatEl())
            tb.insertOnStackAfter(furthestBlock(), adopter)
        }
        return true
    }
}
class Text <: HtmlTreeBuilderState {
    public func toString() {
        "Text"
    }

    // in script, style etc. normally treated as data tags
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (t.isCharacter()) {
            tb.insert(t.asCharacter())
        } else if (t.isEOF()) {
            tb.error(this)

            // if current node is script: already started
            tb.pop()
            tb.transition(tb.originalState())
            return tb.process(t)
        } else if (t.isEndTag()) {
            // if: An end tag whose tag name is "script" -- scripting nesting level, if evaluating scripts
            tb.pop()
            tb.transition(tb.originalState())
        }
        return true
    }
}
class InTable <: HtmlTreeBuilderState {
    public func toString() {
        "InTable"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (t.isCharacter() && inSorted(tb.currentElement().normalName(), Constants.InTableFoster)) {
            tb.newPendingTableCharacters()
            tb.markInsertionMode()
            tb.transition(InTableText)
            return tb.process(t)
        } else if (t.isComment()) {
            tb.insert(t.asComment())
            return true
        } else if (t.isDoctype()) {
            tb.error(this)
            return false
        } else if (t.isStartTag()) {
            let startTag = t.asStartTag()
            let name = startTag.normalName()
            if (name.equals("caption")) {
                tb.clearStackToTableContext()
                tb.insertMarkerToFormattingElements()
                tb.insert(startTag)
                tb.transition(InCaption)
            } else if (name.equals("colgroup")) {
                tb.clearStackToTableContext()
                tb.insert(startTag)
                tb.transition(InColumnGroup)
            } else if (name.equals("col")) {
                tb.clearStackToTableContext()
                tb.processStartTag("colgroup")
                return tb.process(t)
            } else if (inSorted(name, Constants.InTableToBody)) {
                tb.clearStackToTableContext()
                tb.insert(startTag)
                tb.transition(InTableBody)
            } else if (inSorted(name, Constants.InTableAddBody)) {
                tb.clearStackToTableContext()
                tb.processStartTag("tbody")
                return tb.process(t)
            } else if (name.equals("table")) {
                tb.error(this)
                if (!tb.inTableScope(name)) { // ignore it
                    return false
                } else {
                    tb.popStackToClose(name)
                    if (!tb.resetInsertionMode()) {
                        // not per spec - but haven't transitioned out of table. so try something else
                        tb.insert(startTag)
                        return true
                    }
                    return tb.process(t)
                }
            } else if (inSorted(name, Constants.InTableToHead)) {
                return tb.process(t, InHead)
            } else if (name.equals("input")) {
                if (!(startTag.hasAttributes() && startTag.attributes().get("type").equalsIgnoreCase("hidden"))) {
                    return anythingElse(t, tb)
                } else {
                    tb.insertEmpty(startTag)
                }
            } else if (name.equals("form")) {
                tb.error(this)
                if (tb.getFormElement().notNone() || tb.onStack("template")) {
                    return false
                } else {
                    tb.insertForm(startTag, false, false) // not added to stack. can associate to template
                }
            } else {
                return anythingElse(t, tb)
            }
            return true
        } else if (t.isEndTag()) {
            let endTag = t.asEndTag()
            let name = endTag.normalName()

            if (name.equals("table")) {
                if (!tb.inTableScope(name)) {
                    tb.error(this)
                    return false
                } else {
                    tb.popStackToClose("table")
                    tb.resetInsertionMode()
                }
            } else if (inSorted(name, Constants.InTableEndErr)) {
                tb.error(this)
                return false
            } else if (name.equals("template")) {
                tb.process(t, InHead)
            } else {
                return anythingElse(t, tb)
            }
            return true
        } else if (t.isEOF()) {
            if (tb.currentElementIs("html")) {
                tb.error(this)
            }
            return true // stops parsing
        }
        return anythingElse(t, tb)
    }

    func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {
        tb.error(this)
        tb.setFosterInserts(true)
        tb.process(t, InBody)
        tb.setFosterInserts(false)
        return true
    }
}
class InTableText <: HtmlTreeBuilderState {
    public func toString() {
        "InTableText"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (t.typ == TokenType.Character) {
            let c = t.asCharacter()
            if (c.getData().equals(nullString)) {
                tb.error(this)
                return false
            } else {
                tb.getPendingTableCharacters().append(c.getData())
            }
        } else {
            if (tb.getPendingTableCharacters().size > 0) {
                for (character in tb.getPendingTableCharacters()) {
                    if (!isWhitespace(character)) {
                        // InTable anything else section:
                        tb.error(this)
                        if (inSorted(tb.currentElement().normalName(), Constants.InTableFoster)) {
                            tb.setFosterInserts(true)
                            tb.process(CharacterToken().data(character), InBody)
                            tb.setFosterInserts(false)
                        } else {
                            tb.process(CharacterToken().data(character), InBody)
                        }
                    } else {
                        tb.insert(CharacterToken().data(character))
                    }
                }
                tb.newPendingTableCharacters()
            }
            tb.transition(tb.originalState())
            return tb.process(t)
        }
        return true
    }
}
class InCaption <: HtmlTreeBuilderState {
    public func toString() {
        "InCaption"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (t.isEndTag() && t.asEndTag().normalName().equals("caption")) {
            let endTag = t.asEndTag()
            let name = endTag.normalName()
            if (!tb.inTableScope(name)) {
                tb.error(this)
                return false
            } else {
                tb.generateImpliedEndTags()
                if (!tb.currentElementIs("caption")) {
                    tb.error(this)
                }
                tb.popStackToClose("caption")
                tb.clearFormattingElementsToLastMarker()
                tb.transition(InTable)
            }
        } else if ((t.isStartTag() && inSorted(t.asStartTag().normalName(), Constants.InCellCol) || t.isEndTag() &&
            t.asEndTag().normalName().equals("table"))) {
            tb.error(this)
            let processed: Bool = tb.processEndTag("caption")
            if (processed) {
                return tb.process(t)
            }
        } else if (t.isEndTag() && inSorted(t.asEndTag().normalName(), Constants.InCaptionIgnore)) {
            tb.error(this)
            return false
        } else {
            return tb.process(t, InBody)
        }
        return true
    }
}
class InColumnGroup <: HtmlTreeBuilderState {
    public func toString() {
        "InColumnGroup"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (isWhitespace(t)) {
            tb.insert(t.asCharacter())
            return true
        }
        match (t.typ) {
            case Some(Comment) => tb.insert(t.asComment())
            case Some(Doctype) => tb.error(this)
            case Some(StartTag) =>
                let startTag = t.asStartTag()
                match (startTag.normalName()) {
                    case "html" => return tb.process(t, InBody)
                    case "col" => tb.insertEmpty(startTag)
                    case "template" => tb.process(t, InHead)
                    case _ => return anythingElse(t, tb)
                }
            case Some(EndTag) =>
                let endTag = t.asEndTag()
                let name = endTag.normalName()
                match (name) {
                    case "colgroup" =>
                        if (!tb.currentElementIs(name)) {
                            tb.error(this)
                            return false
                        } else {
                            tb.pop()
                            tb.transition(InTable)
                        }
                    case "template" => tb.process(t, InHead)
                    case _ => return anythingElse(t, tb)
                }
            case Some(EOF) =>
                if (tb.currentElementIs("html")) {
                    return true // stop parsing; frag case
                } else {
                    return anythingElse(t, tb)
                }
            case _ => return anythingElse(t, tb)
        }
        return true
    }

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {
        if (!tb.currentElementIs("colgroup")) {
            tb.error(this)
            return false
        }
        tb.pop()
        tb.transition(InTable)
        tb.process(t)
        return true
    }
}
class InTableBody <: HtmlTreeBuilderState {
    public func toString() {
        "InTableBody"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        match (t.typ) {
            case Some(StartTag) =>
                let startTag = t.asStartTag()
                let name = startTag.normalName()
                if (name.equals("tr")) {
                    tb.clearStackToTableBodyContext()
                    tb.insert(startTag)
                    tb.transition(InRow)
                } else if (inSorted(name, Constants.InCellNames)) {
                    tb.error(this)
                    tb.processStartTag("tr")
                    return tb.process(startTag)
                } else if (inSorted(name, Constants.InTableBodyExit)) {
                    return exitTableBody(t, tb)
                } else {
                    return anythingElse(t, tb)
                }
            case Some(EndTag) =>
                let endTag = t.asEndTag()
                let name = endTag.normalName()
                if (inSorted(name, Constants.InTableEndIgnore)) {
                    if (!tb.inTableScope(name)) {
                        tb.error(this)
                        return false
                    } else {
                        tb.clearStackToTableBodyContext()
                        tb.pop()
                        tb.transition(InTable)
                    }
                } else if (name.equals("table")) {
                    return exitTableBody(t, tb)
                } else if (inSorted(name, Constants.InTableBodyEndIgnore)) {
                    tb.error(this)
                    return false
                } else {
                    return anythingElse(t, tb)
                }
            case _ => return anythingElse(t, tb)
        }
        return true
    }

    private func exitTableBody(t: Token, tb: HtmlTreeBuilder): Bool {
        if (!(tb.inTableScope("tbody") || tb.inTableScope("thead") || tb.inScope("tfoot"))) {
            // frag case
            tb.error(this)
            return false
        }
        tb.clearStackToTableBodyContext()
        tb.processEndTag(tb.currentElement().normalName()) // tbody, tfoot, thead
        return tb.process(t)
    }

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {
        return tb.process(t, InTable)
    }
}
class InRow <: HtmlTreeBuilderState {
    public func toString() {
        "InRow"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (t.isStartTag()) {
            let startTag = t.asStartTag()
            let name = startTag.normalName()

            if (inSorted(name, Constants.InCellNames)) {
                tb.clearStackToTableRowContext()
                tb.insert(startTag)
                tb.transition(InCell)
                tb.insertMarkerToFormattingElements()
            } else if (inSorted(name, Constants.InRowMissing)) {
                return handleMissingTr(t, tb)
            } else {
                return anythingElse(t, tb)
            }
        } else if (t.isEndTag()) {
            let endTag = t.asEndTag()
            let name = endTag.normalName()

            if (name.equals("tr")) {
                if (!tb.inTableScope(name)) {
                    tb.error(this) // frag
                    return false
                }
                tb.clearStackToTableRowContext()
                tb.pop() // tr
                tb.transition(InTableBody)
            } else if (name.equals("table")) {
                return handleMissingTr(t, tb)
            } else if (inSorted(name, Constants.InTableToBody)) {
                if (!tb.inTableScope(name) || !tb.inTableScope("tr")) {
                    tb.error(this)
                    return false
                }
                tb.clearStackToTableRowContext()
                tb.pop() // tr
                tb.transition(InTableBody)
            } else if (inSorted(name, Constants.InRowIgnore)) {
                tb.error(this)
                return false
            } else {
                return anythingElse(t, tb)
            }
        } else {
            return anythingElse(t, tb)
        }
        return true
    }

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {
        return tb.process(t, InTable)
    }

    private func handleMissingTr(t: Token, tb: TreeBuilder): Bool {
        let processed: Bool = tb.processEndTag("tr")
        if (processed) {
            return tb.process(t)
        } else {
            return false
        }
    }
}
class InCell <: HtmlTreeBuilderState {
    public func toString() {
        "InCell"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (t.isEndTag()) {
            let endTag = t.asEndTag()
            let name = endTag.normalName()

            if (inSorted(name, Constants.InCellNames)) {
                if (!tb.inTableScope(name)) {
                    tb.error(this)
                    tb.transition(InRow) // might not be in scope if empty: <td /> and processing fake end tag
                    return false
                }
                tb.generateImpliedEndTags()
                if (!tb.currentElementIs(name)) {
                    tb.error(this)
                }
                tb.popStackToClose(name)
                tb.clearFormattingElementsToLastMarker()
                tb.transition(InRow)
            } else if (inSorted(name, Constants.InCellBody)) {
                tb.error(this)
                return false
            } else if (inSorted(name, Constants.InCellTable)) {
                if (!tb.inTableScope(name)) {
                    tb.error(this)
                    return false
                }
                closeCell(tb)
                return tb.process(t)
            } else {
                return anythingElse(t, tb)
            }
        } else if (t.isStartTag() && inSorted(t.asStartTag().normalName(), Constants.InCellCol)) {
            if (!(tb.inTableScope("td") || tb.inTableScope("th"))) {
                tb.error(this)
                return false
            }
            closeCell(tb)
            return tb.process(t)
        } else {
            return anythingElse(t, tb)
        }
        return true
    }

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {
        return tb.process(t, InBody)
    }

    private func closeCell(tb: HtmlTreeBuilder): Unit {
        if (tb.inTableScope("td")) {
            tb.processEndTag("td")
        } else {
            tb.processEndTag("th") // only here if th or td in scope
        }
    }
}
class InSelect <: HtmlTreeBuilderState {
    public func toString() {
        "InSelect"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        match (t.typ) {
            case Some(Character) =>
                let c = t.asCharacter()
                if (c.getData().equals(nullString)) {
                    tb.error(this)
                    return false
                } else {
                    tb.insert(c)
                }
            case Some(Comment) => tb.insert(t.asComment())
            case Some(Doctype) =>
                tb.error(this)
                return false
            case Some(StartTag) =>
                let start = t.asStartTag()
                let name = start.normalName()
                if (name.equals("html")) {
                    return tb.process(start, InBody)
                } else if (name.equals("option")) {
                    if (tb.currentElementIs("option")) {
                        tb.processEndTag("option")
                    }
                    tb.insert(start)
                } else if (name.equals("optgroup")) {
                    if (tb.currentElementIs("option")) {
                        tb.processEndTag("option") // pop option and flow to pop optgroup
                    }
                    if (tb.currentElementIs("optgroup")) {
                        tb.processEndTag("optgroup")
                    }
                    tb.insert(start)
                } else if (name.equals("select")) {
                    tb.error(this)
                    return tb.processEndTag("select")
                } else if (inSorted(name, Constants.InSelectEnd)) {
                    tb.error(this)
                    if (!tb.inSelectScope("select")) {
                        return false // frag
                    }
                    tb.processEndTag("select")
                    return tb.process(start)
                } else if (name.equals("script") || name.equals("template")) {
                    return tb.process(t, InHead)
                } else {
                    return anythingElse(t, tb)
                }
            case Some(EndTag) =>
                let end = t.asEndTag()
                let name = end.normalName()
                match (name) {
                    case "optgroup" =>
                        if (tb.currentElementIs("option") && tb.aboveOnStack(tb.currentElement()).notNone() &&
                            tb.aboveOnStack(tb.currentElement())().normalName().equals("optgroup")) {
                            tb.processEndTag("option")
                        }
                        if (tb.currentElementIs("optgroup")) {
                            tb.pop()
                        } else {
                            tb.error(this)
                        }
                    case "option" =>
                        if (tb.currentElementIs("option")) {
                            tb.pop()
                        } else {
                            tb.error(this)
                        }
                    case "select" =>
                        if (!tb.inSelectScope(name)) {
                            tb.error(this)
                            return false
                        } else {
                            tb.popStackToClose(name)
                            tb.resetInsertionMode()
                        }
                    case "template" => return tb.process(t, InHead)
                    case _ => return anythingElse(t, tb)
                }
            case Some(EOF) =>
                if (!tb.currentElementIs("html")) {
                    tb.error(this)
                }
            case _ => return anythingElse(t, tb)
        }
        return true
    }

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {
        tb.error(this)
        return false
    }
}
class InSelectInTable <: HtmlTreeBuilderState {
    public func toString() {
        "InSelectInTable"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (t.isStartTag() && inSorted(t.asStartTag().normalName(), Constants.InSelectTableEnd)) {
            tb.error(this)
            tb.popStackToClose("select")
            tb.resetInsertionMode()
            return tb.process(t)
        } else if (t.isEndTag() && inSorted(t.asEndTag().normalName(), Constants.InSelectTableEnd)) {
            tb.error(this)
            if (tb.inTableScope(t.asEndTag().normalName())) {
                tb.popStackToClose("select")
                tb.resetInsertionMode()
                return (tb.process(t))
            } else {
                return false
            }
        } else {
            return tb.process(t, InSelect)
        }
    }
}
class InTemplate <: HtmlTreeBuilderState {
    public func toString() {
        "InTemplate"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        var name: String
        match (t.typ) {
            case Some(Character) | Some(Comment) | Some(Doctype) => tb.process(t, InBody)
            case Some(StartTag) =>
                name = t.asStartTag().normalName()
                if (inSorted(name, Constants.InTemplateToHead)) {
                    tb.process(t, InHead)
                } else if (inSorted(name, Constants.InTemplateToTable)) {
                    tb.popTemplateMode()
                    tb.pushTemplateMode(InTable)
                    tb.transition(InTable)
                    return tb.process(t)
                } else if (name.equals("col")) {
                    tb.popTemplateMode()
                    tb.pushTemplateMode(InColumnGroup)
                    tb.transition(InColumnGroup)
                    return tb.process(t)
                } else if (name.equals("tr")) {
                    tb.popTemplateMode()
                    tb.pushTemplateMode(InTableBody)
                    tb.transition(InTableBody)
                    return tb.process(t)
                } else if (name.equals("td") || name.equals("th")) {
                    tb.popTemplateMode()
                    tb.pushTemplateMode(InRow)
                    tb.transition(InRow)
                    return tb.process(t)
                } else {
                    tb.popTemplateMode()
                    tb.pushTemplateMode(InBody)
                    tb.transition(InBody)
                    return tb.process(t)
                }
            case Some(EndTag) =>
                name = t.asEndTag().normalName()
                if (name.equals("template")) {
                    tb.process(t, InHead)
                } else {
                    tb.error(this)
                    return false
                }
            case Some(EOF) =>
                if (!tb.onStack("template")) { // stop parsing
                    return true
                }
                tb.error(this)
                tb.popStackToClose("template")
                tb.clearFormattingElementsToLastMarker()
                tb.popTemplateMode()
                tb.resetInsertionMode()

                // spec deviation - if we did not break out of Template, stop processing, and don't worry about cleaning up ultra-deep template stacks
                // limited depth because this can recurse and will blow stack if too deep
                if (tb.state().refEq(InTemplate) && tb.templateModeSize() < 12) {
                    return tb.process(t)
                } else {
                    return true
                }
            case _ => ()
        }
        return true
    }
}
class AfterBody <: HtmlTreeBuilderState {
    public func toString() {
        "AfterBody"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (isWhitespace(t)) {
            tb.insert(t.asCharacter()) // out of spec - include whitespace. spec would move into body
        } else if (t.isComment()) {
            tb.insert(t.asComment()) // into html node
        } else if (t.isDoctype()) {
            tb.error(this)
            return false
        } else if (t.isStartTag() && t.asStartTag().normalName().equals("html")) {
            return tb.process(t, InBody)
        } else if (t.isEndTag() && t.asEndTag().normalName().equals("html")) {
            if (tb.isFragmentParsing()) {
                tb.error(this)
                return false
            } else {
                if (tb.onStack("html")) {
                    tb.popStackToClose("html")
                }
                tb.transition(AfterAfterBody)
            }
        } else if (t.isEOF()) {
            // chillax! we're done
        }
        else {
            tb.error(this)
            tb.resetBody()
            return tb.process(t)
        }
        return true
    }
}
class InFrameset <: HtmlTreeBuilderState {
    public func toString() {
        "InFrameset"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (isWhitespace(t)) {
            tb.insert(t.asCharacter())
        } else if (t.isComment()) {
            tb.insert(t.asComment())
        } else if (t.isDoctype()) {
            tb.error(this)
            return false
        } else if (t.isStartTag()) {
            let start = t.asStartTag()
            match (start.normalName()) {
                case "html" => return tb.process(start, InBody)
                case "frameset" => tb.insert(start)
                case "frame" => tb.insertEmpty(start)
                case "noframes" => return tb.process(start, InHead)
                case _ =>
                    tb.error(this)
                    return false
            }
        } else if (t.isEndTag() && t.asEndTag().normalName().equals("frameset")) {
            if (tb.currentElementIs("html")) { // frag
                tb.error(this)
                return false
            } else {
                tb.pop()
                if (!tb.isFragmentParsing() && !tb.currentElementIs("frameset")) {
                    tb.transition(AfterFrameset)
                }
            }
        } else if (t.isEOF()) {
            if (!tb.currentElementIs("html")) {
                tb.error(this)
                return true
            }
        } else {
            tb.error(this)
            return false
        }
        return true
    }
}
class AfterFrameset <: HtmlTreeBuilderState {
    public func toString() {
        "AfterFrameset"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (isWhitespace(t)) {
            tb.insert(t.asCharacter())
        } else if (t.isComment()) {
            tb.insert(t.asComment())
        } else if (t.isDoctype()) {
            tb.error(this)
            return false
        } else if (t.isStartTag() && t.asStartTag().normalName().equals("html")) {
            return tb.process(t, InBody)
        } else if (t.isEndTag() && t.asEndTag().normalName().equals("html")) {
            tb.transition(AfterAfterFrameset)
        } else if (t.isStartTag() && t.asStartTag().normalName().equals("noframes")) {
            return tb.process(t, InHead)
        } else if (t.isEOF()) {
            // cool your heels, we're complete
        }
        else {
            tb.error(this)
            return false
        }
        return true
    }
}
class AfterAfterBody <: HtmlTreeBuilderState {
    public func toString() {
        "AfterAfterBody"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (t.isComment()) {
            tb.insert(t.asComment())
        } else if (t.isDoctype() || (t.isStartTag() && t.asStartTag().normalName().equals("html"))) {
            return tb.process(t, InBody)
        } else if (isWhitespace(t)) {
            tb.insert(t.asCharacter())
        } else if (t.isEOF()) {
            // nice work chuck
        }
        else {
            tb.error(this)
            tb.resetBody()
            return tb.process(t)
        }
        return true
    }
}
class AfterAfterFrameset <: HtmlTreeBuilderState {
    public func toString() {
        "AfterAfterFrameset"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        if (t.isComment()) {
            tb.insert(t.asComment())
        } else if (t.isDoctype() || isWhitespace(t) || (t.isStartTag() && t.asStartTag().normalName().equals("html"))) {
            return tb.process(t, InBody)
        } else if (t.isEOF()) {
            // nice work chuck
        }
        else if (t.isStartTag() && t.asStartTag().normalName().equals("noframes")) {
            return tb.process(t, InHead)
        } else {
            tb.error(this)
            return false
        }
        return true
    }
}
class ForeignContent <: HtmlTreeBuilderState {
    public func toString() {
        "ForeignContent"
    }
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {
        return true
    }
}
