package soup4cj

class QueryParser <: ToString {
    private static let combinators: Array<Char> = [',', '>', '+', '~', ' ']

    private static let AttributeEvals: Array<String> = ["=", "!=", "^=", "$=", "*=", "~="]

    private var tq: TokenQueue

    private var query: String

    private var evals: ArrayList<Evaluator> = ArrayList<Evaluator>()

    /*
     * Create a new QueryParser.
     *
     * @param query CSS query
     */
    private init(queryStr: String) {
        Validate.notEmpty(queryStr)
        this.query = queryStr.strip()
        this.tq = TokenQueue(this.query)
    }

    /*
     * Parse a CSS query into an Evaluator.
     *
     * @param query CSS query
     * @return Evaluator
     */
    public static func parse(query: String): Evaluator {
        try {
            let p: QueryParser = QueryParser(query)
            return p.doParse()
        } catch (e: ValidationException) {
            throw SelectorParseException(e.message)
        }
    }

    /*
     * Parse the query
     * @return Evaluator
     */
    func doParse(): Evaluator {
        tq.consumeWhitespace()

        if (tq.matchesAny(combinators)) { // if starts with a combinator, use root as elements
            evals.append(StructuralEvaluatorRoot())
            combinator(tq.consume())
        } else {
            findElements()
        }

        while (!tq.isEmpty()) {
            // hierarchy and extras
            let seenWhite: Bool = tq.consumeWhitespace()

            if (tq.matchesAny(combinators)) {
                combinator(tq.consume())
            } else if (seenWhite) {
                combinator(' ')
            } else { // E.class, E#id, E[attr] etc. AND
                findElements() // take next el, #. etc off queue
            }
        }

        if (evals.size == 1) {
            return evals[0]
        }

        return CombiningEvaluatorAnd(evals)
    }

    private func combinator(combinator: Char): Unit {
        tq.consumeWhitespace()
        let subQuery: String = consumeSubQuery() // support multi > childs

        var rootEval: ?Evaluator // the new topmost evaluator
        var currentEval: ?Evaluator // the let the:evaluator new eval will be combined to. could be root, or rightmost or.
        let newEval: Evaluator = parse(subQuery) // the evaluator to add into target evaluator
        var replaceRightMost: Bool = false

        if (evals.size == 1) {
            currentEval = evals[0]
            rootEval = currentEval

            // make sure OR (,) has precedence:
            if (rootEval.instanceof<CombiningEvaluatorOr>() && combinator != ',') {
                currentEval = currentEval.instanceget<CombiningEvaluatorOr>().rightMostEvaluator()

                // assert currentEval != null // rightMost signature can return null (if none set), but always will have one by this point
                replaceRightMost = true
            }
        } else {
            currentEval = CombiningEvaluatorAnd(evals)
            rootEval = currentEval
        }
        evals.clear()

        // for most combinators: change the current eval into an AND of the current eval and the new eval
        currentEval = match (combinator) {
            case '>' => CombiningEvaluatorAnd([StructuralEvaluatorImmediateParent(currentEval()), newEval])
            case ' ' => CombiningEvaluatorAnd([StructuralEvaluatorParent(currentEval()), newEval])
            case '+' => CombiningEvaluatorAnd([StructuralEvaluatorImmediatePreviousSibling(currentEval()), newEval])
            case '~' => CombiningEvaluatorAnd([StructuralEvaluatorPreviousSibling(currentEval()), newEval])
            case ',' =>
                match (currentEval) {
                    case Some(v: CombiningEvaluatorOr) => v.add(newEval)
                    case _ => CombiningEvaluatorOr().add(currentEval()).add(newEval)
                }
            case _ => throw SelectorParseException("Unknown combinator '${combinator}'")
        }

        if (replaceRightMost) {
            rootEval.instanceget<CombiningEvaluatorOr>().replaceRightMostEvaluator(currentEval())
        } else {
            rootEval = currentEval
        }
        evals.append(rootEval())
    }

    private func consumeSubQuery(): String {
        let sq = StringUtil.borrowBuilder()
        while (!tq.isEmpty()) {
            if (tq.matches("(")) {
                sq.append("(").append(tq.chompBalanced('(', ')')).append(")")
            } else if (tq.matches("[")) {
                sq.append("[").append(tq.chompBalanced('[', ']')).append("]")
            } else if (tq.matchesAny(combinators)) {
                if (sq.size > 0) {
                    break
                } else {
                    tq.consume()
                }
            } else {
                sq.append(tq.consume())
            }
        }
        return StringUtil.releaseBuilder(sq)
    }

    private func findElements(): Unit {
        if (tq.matchChomp("#")) {
            byId()
        } else if (tq.matchChomp(".")) {
            byClass()
        } else if (tq.matchesWord() || tq.matches("*|")) {
            byTag()
        } else if (tq.matches("[")) {
            byAttribute()
        } else if (tq.matchChomp("*")) {
            allElements()
        } else if (tq.matchChomp(":lt(")) {
            indexLessThan()
        } else if (tq.matchChomp(":gt(")) {
            indexGreaterThan()
        } else if (tq.matchChomp(":eq(")) {
            indexEquals()
        } else if (tq.matches(":has(")) {
            has()
        } else if (tq.matches(":contains(")) {
            contains(false)
        } else if (tq.matches(":containsOwn(")) {
            contains(true)
        } else if (tq.matches(":containsWholeText(")) {
            containsWholeText(false)
        } else if (tq.matches(":containsWholeOwnText(")) {
            containsWholeText(true)
        } else if (tq.matches(":containsData(")) {
            containsData()
        } else if (tq.matches(":matches(")) {
            matches(false)
        } else if (tq.matches(":matchesOwn(")) {
            matches(true)
        } else if (tq.matches(":matchesWholeText(")) {
            matchesWholeText(false)
        } else if (tq.matches(":matchesWholeOwnText(")) {
            matchesWholeText(true)
        } else if (tq.matches(":not(")) {
            not()
        } else if (tq.matchChomp(":nth-child(")) {
            cssNthChild(false, false)
        } else if (tq.matchChomp(":nth-last-child(")) {
            cssNthChild(true, false)
        } else if (tq.matchChomp(":nth-of-type(")) {
            cssNthChild(false, true)
        } else if (tq.matchChomp(":nth-last-of-type(")) {
            cssNthChild(true, true)
        } else if (tq.matchChomp(":first-child")) {
            evals.append(EvaluatorIsFirstChild())
        } else if (tq.matchChomp(":last-child")) {
            evals.append(EvaluatorIsLastChild())
        } else if (tq.matchChomp(":first-of-type")) {
            evals.append(EvaluatorIsFirstOfType())
        } else if (tq.matchChomp(":last-of-type")) {
            evals.append(EvaluatorIsLastOfType())
        } else if (tq.matchChomp(":only-child")) {
            evals.append(EvaluatorIsOnlyChild())
        } else if (tq.matchChomp(":only-of-type")) {
            evals.append(EvaluatorIsOnlyOfType())
        } else if (tq.matchChomp(":empty")) {
            evals.append(EvaluatorIsEmpty())
        } else if (tq.matchChomp(":root")) {
            evals.append(EvaluatorIsRoot())
        } else if (tq.matchChomp(":matchText")) {
            evals.append(EvaluatorMatchText())
        } else {
            // unhandled
            throw SelectorParseException("Could not parse query '${query}': unexpected token at '${tq.remainder()}'")
        }
    }

    private func byId(): Unit {
        let id: String = tq.consumeCssIdentifier()
        Validate.notEmpty(id)
        evals.append(EvaluatorId(id))
    }

    private func byClass(): Unit {
        let className: String = tq.consumeCssIdentifier()
        Validate.notEmpty(className)
        evals.append(EvaluatorClass(className.strip()))
    }

    private func byTag(): Unit {
        // todo - these aren't dealing perfectly with case sensitivity. For case sensitive parsers, we should also make
        // the tag in the selector case-sensitive (and also attribute names). But for now, normalize (lower-case) for
        // consistency - both the selector and the element tag
        var tagName: String = Normalizer.normalize(tq.consumeElementSelector())
        Validate.notEmpty(tagName)

        // namespaces: wildcard match equals(tagName) or ending in ":"+tagName
        if (tagName.startsWith("*|")) {
            let plainTag: String = tagName.substring(2) // strip *|
            evals.append(
                CombiningEvaluatorOr([EvaluatorTag(plainTag), EvaluatorTagEndsWith(tagName.replace("*|", ":"))])
            )
        } else {
            // namespaces: if element name is "abc:def", selector must be "abc|def", so flip:
            if (tagName.contains("|")) {
                tagName = tagName.replace("|", ":")
            }

            evals.append(EvaluatorTag(tagName))
        }
    }

    private func byAttribute(): Unit {
        let cq: TokenQueue = TokenQueue(tq.chompBalanced('[', ']')) // content queue
        let key: String = cq.consumeToAny(AttributeEvals) // eq, not, start, end, contain, match, (no val)
        Validate.notEmpty(key)
        cq.consumeWhitespace()

        if (cq.isEmpty()) {
            if (key.startsWith("^")) {
                evals.append(EvaluatorAttributeStarting(key.substring(1)))
            } else {
                evals.append(EvaluatorAttribute(key))
            }
        } else {
            if (cq.matchChomp("=")) {
                evals.append(EvaluatorAttributeWithValue(key, cq.remainder()))
            } else if (cq.matchChomp("!=")) {
                evals.append(EvaluatorAttributeWithValueNot(key, cq.remainder()))
            } else if (cq.matchChomp("^=")) {
                evals.append(EvaluatorAttributeWithValueStarting(key, cq.remainder()))
            } else if (cq.matchChomp("$=")) {
                evals.append(EvaluatorAttributeWithValueEnding(key, cq.remainder()))
            } else if (cq.matchChomp("*=")) {
                evals.append(EvaluatorAttributeWithValueContaining(key, cq.remainder()))
            } else if (cq.matchChomp("~=")) {
                evals.append(EvaluatorAttributeWithValueMatching(key, Regex(cq.remainder())))
            } else {
                throw SelectorParseException(
                    "Could not parse attribute query '${query}': unexpected token at '${cq.remainder()}'")
            }
        }
    }

    private func allElements(): Unit {
        evals.append(EvaluatorAllElements())
    }

    // pseudo selectors :lt, :gt, :eq
    private func indexLessThan(): Unit {
        evals.append(EvaluatorIndexLessThan(consumeIndex()))
    }

    private func indexGreaterThan(): Unit {
        evals.append(EvaluatorIndexGreaterThan(consumeIndex()))
    }

    private func indexEquals(): Unit {
        evals.append(EvaluatorIndexEquals(consumeIndex()))
    }

    //pseudo selectors :first-child, :last-child, :nth-child, ...
    private static let NTH_AB = Regex("(([+-])?(\\d+)?)n(\\s*([+-])?\\s*\\d+)?", RegexOption().ignoreCase())
    private static let NTH_B = Regex("([+-])?(\\d+)")
    private static let REPLACE = Regex("^\\+")

    private func cssNthChild(backwards: Bool, ofType: Bool): Unit {
        let argS: String = Normalizer.normalize(tq.chompTo(")"))
        let mAB: ?MatchData = NTH_AB.matcher(argS).find()
        let mB: ?MatchData = NTH_B.matcher(argS).find()
        let (a, b) = if ("odd" == argS) {
            (2, 1)
        } else if ("even" == argS) {
            (2, 0)
        } else if (mAB.notNone()) {
            let group = mAB()
            (if (group.groupNumber() >= 3) {
                    Int64.parse(REPLACE.matcher(group.matchStr(1)).replace(""))
                } else {
                    1
                }, if (group.groupNumber() >= 4) {
                    Int64.parse(REPLACE.matcher(group.matchStr(4)).replace(""))
                } else {
                    0
                })
        } else if (mB.notNone()) {
            let group = mB()
            (0, Int64.parse(REPLACE.matcher(group.matchStr(0)).replace("")))
        } else {
            throw SelectorParseException("Could not parse nth-index '${argS}': unexpected format")
        }
        if (ofType) {
            if (backwards) {
                evals.append(EvaluatorIsNthLastOfType(a, b))
            } else {
                evals.append(EvaluatorIsNthOfType(a, b))
            }
        } else {
            if (backwards) {
                evals.append(EvaluatorIsNthLastChild(a, b))
            } else {
                evals.append(EvaluatorIsNthChild(a, b))
            }
        }
    }

    private func consumeIndex(): Int64 {
        let indexS: String = tq.chompTo(")").strip()
        Validate.isTrue(StringUtil.isNumeric(indexS), "Index must be numeric")
        return Int64.parse(indexS)
    }

    // pseudo selector :has(el)
    private func has(): Unit {
        tq.consume(":has")
        let subQuery: String = tq.chompBalanced('(', ')')
        Validate.notEmpty(subQuery, ":has(selector) sub-select must not be empty")
        evals.append(StructuralEvaluatorHas(parse(subQuery)))
    }

    // pseudo selector :contains(text), containsOwn(text)
    private func contains(own: Bool): Unit {
        let query: String = if (own) {
            ":containsOwn"
        } else {
            ":contains"
        }
        tq.consume(query)
        let searchText: String = TokenQueue.unescape(tq.chompBalanced('(', ')'))
        Validate.notEmpty(searchText, query + "(text) query must not be empty")
        evals.append(
            if (own) {
                EvaluatorContainsOwnText(searchText)
            } else {
                EvaluatorContainsText(searchText)
            }
        )
    }

    private func containsWholeText(own: Bool): Unit {
        let query: String = if (own) {
            ":containsWholeOwnText"
        } else {
            ":containsWholeText"
        }
        tq.consume(query)
        let searchText: String = TokenQueue.unescape(tq.chompBalanced('(', ')'))
        Validate.notEmpty(searchText, query + "(text) query must not be empty")
        evals.append(
            if (own) {
                EvaluatorContainsWholeOwnText(searchText)
            } else {
                EvaluatorContainsWholeText(searchText)
            }
        )
    }

    // pseudo selector :containsData(data)
    private func containsData(): Unit {
        tq.consume(":containsData")
        let searchText: String = TokenQueue.unescape(tq.chompBalanced('(', ')'))
        Validate.notEmpty(searchText, ":containsData(text) query must not be empty")
        evals.append(EvaluatorContainsData(searchText))
    }

    // :matches(regex), matchesOwn(regex)
    private func matches(own: Bool): Unit {
        let query: String = if (own) {
            ":matchesOwn"
        } else {
            ":matches"
        }
        tq.consume(query)
        let regex: String = tq.chompBalanced('(', ')') // don't unescape, as regex bits will be escaped
        Validate.notEmpty(regex, query + "(regex) query must not be empty")

        evals.append(
            if (own) {
                EvaluatorMatchesOwn(Regex(regex))
            } else {
                EvaluatorMatches(Regex(regex))
            }
        )
    }

    // :matches(regex), matchesOwn(regex)
    private func matchesWholeText(own: Bool): Unit {
        let query: String = if (own) {
            ":matchesWholeOwnText"
        } else {
            ":matchesWholeText"
        }
        tq.consume(query)
        let regex: String = tq.chompBalanced('(', ')') // don't unescape, as regex bits will be escaped
        Validate.notEmpty(regex, query + "(regex) query must not be empty")

        evals.append(
            if (own) {
                EvaluatorMatchesWholeOwnText(Regex(regex))
            } else {
                EvaluatorMatchesWholeText(Regex(regex))
            }
        )
    }

    // :not(selector)
    private func not(): Unit {
        tq.consume(":not")
        let subQuery: String = tq.chompBalanced('(', ')')
        Validate.notEmpty(subQuery, ":not(selector) subselect must not be empty")

        evals.append(StructuralEvaluatorNot(parse(subQuery)))
    }

    public func toString(): String {
        return query
    }
}
