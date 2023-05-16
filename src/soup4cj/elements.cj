package soup4cj

/*
 * A list of Elements, with methods that act on every element in the list.
 */
public class Elements <: ToString & Iterable<Element> & Equatable<Elements> {
    private var elementsValue: ArrayList<Element>

    public prop let elementArr: ArrayList<Element> {
        get() {
            elementsValue
        }
    }

    public prop let size: Int64 {
        get() {
            elementsValue.size
        }
    }

    public operator func [](i: Int64): Element {
        elementsValue[i]
    }

    public init() {
        elementsValue = ArrayList<Element>()
    }

    public init(initialCapacity: Int64) {
        elementsValue = ArrayList<Element>(initialCapacity)
    }

    public init(elements: Collection<Element>) {
        elementsValue = ArrayList<Element>(elements)
    }

    public init(elements: Array<Element>) {
        elementsValue = ArrayList<Element>(elements)
    }

    /*
     * Get an attribute value from the first matched element that has the attribute.
     *
     * @param attributeKey The attribute key.
     * @return The attribute value from the first matched element that has the attribute.. If no elements were matched (isEmpty() == true),
     * or if the no elements have the attribute, returns empty string.
     */
    public func attr(attributeKey: String): String {
        for (element in elementsValue) {
            if (element.hasAttr(attributeKey)) {
                return element.attr(attributeKey)
            }
        }
        return ""
    }

    /*
     * Checks if any of the matched elements have this attribute defined.
     *
     * @param attributeKey attribute key
     * @return true if any of the elements have the attribute; false if none do.
     */
    public func hasAttr(attributeKey: String): Bool {
        for (element in elementsValue) {
            if (element.hasAttr(attributeKey)) {
                return true
            }
        }
        return false
    }

    /*
     * Get the attribute value for each of the matched elements. If an element does not have this attribute, no value is
     * included in the result set for that element.
     *
     * @param attributeKey the attribute name to return values for. You can add the abs: prefix to the key to get absolute URLs from relative URLs, e.g.: doc.select("a").eachAttr("abs:href") .
     * @return a list of each element's attribute value for the attribute
     */
    public func eachAttr(attributeKey: String): ArrayList<String> {
        var attrs: ArrayList<String> = ArrayList<String>(elementsValue.size)
        for (element in elementsValue) {
            if (element.hasAttr(attributeKey)) {
                attrs.append(element.attr(attributeKey))
            }
        }
        return attrs
    }

    /*
     * Set an attribute on all matched elements.
     *
     * @param attributeKey attribute key
     * @param attributeValue attribute value
     * @return this
     */
    public func attr(attributeKey: String, attributeValue: String): Elements {
        for (element in elementsValue) {
            element.attr(attributeKey, attributeValue)
        }
        return this
    }

    /*
     * Remove an attribute from every matched element.
     *
     * @param attributeKey The attribute to remove.
     * @return this (for chaining)
     */
    public func removeAttr(attributeKey: String): Elements {
        for (element in elementsValue) {
            element.removeAttr(attributeKey)
        }
        return this
    }

    /*
     * Get the combined outer HTML of all matched elements. Alias of outerHtml().
     *
     * @return string of all element's outer HTML.
     */
    public override func toString(): String {
        return ""
    }

    /*
     * Removes the matched elements from the DOM, and moves their children up into their parents.
     * This has the effect of dropping the elements but keeping their children.
     * E.g. with HTML:
     * <div><font>One</font> <font><a href="/">Two</a></font></div>
     * doc.select("font").unwrap();
     * HTML = <div>One <a href="/">Two</a></div>
     *
     * @return this (for chaining)
     */
    public func unwrap(): Elements {
        for (element in elementsValue) {
            element.unwrap()
        }
        return this
    }

    /*
     * Empty (remove all child nodes from) each matched element.
     * E.g. HTML: <div><p>Hello <b>there</b></p> <p>now</p></div>
     * doc.select("p").empty();
     * HTML = <div><p></p> <p></p></div>
     *
     * @return this, for chaining
     */
    public func empty(): Elements {
        for (element in elementsValue) {
            element.empty()
        }
        return this
    }

    /*
     * Remove each matched element from the DOM. This is similar to setting the outer HTML of each element to nothing.
     * E.g. HTML: <div><p>Hello</p> <p>there</p> <img /></div>
     * doc.select("p").remove();
     * HTML = <div> <img /></div>
     *
     * @return this, for chaining
     */
    public func remove(): Elements {
        for (element in elementsValue) {
            element.remove()
        }
        return this
    }

    /*
     * Get the nth matched element as an Elements object.
     *
     * @param index the (zero-based) index of the element in the list to retain
     * @return Elements containing only the specified element, or, if that element did not exist, an empty list.
     */
    public func eq(index: Int64): Elements {
        return if (elementsValue.size > index) {
            Elements(elementsValue[index])
        } else {
            Elements()
        }
    }

    /*
     * Get the first matched element.
     *
     * @return The first matched element, or none if contents is empty.
     */
    public func first(): ?Element {
        if (elementsValue.isEmpty()) {
            return None
        } else {
            return elementsValue[0]
        }
    }

    /*
     * Get the last matched element.
     *
     * @return The last matched element, or none if contents is empty.
     */
    public func last(): ?Element {
        return if (elementsValue.isEmpty()) {
            None
        } else {
            elementsValue[elementsValue.size - 1]
        }
    }

    /*
     * Get DataNode nodes that are direct child nodes of the selected elements. DataNode nodes contain the
     * content of tags such as script, style etc and are distinct from TextNodes.
     *
     * @return Data nodes, or an empty list if none.
     */
    public func dataNodes(): ArrayList<DataNode> {
        return childNodesOfType<DataNode>()
    }

    func childNodesOfType<T>(): ArrayList<T> {
        var nodes: ArrayList<T> = ArrayList<T>()
        for (el in elementsValue) {
            for (i in 0..el.childNodeSize()) {
                var node: Node = el.childNode(i)
                if (node is T) {
                    var comment: T = (node as T)()
                    nodes.append(comment)
                }
            }
        }
        return nodes
    }

    public func iterator(): Iterator<Element> {
        return elementArr.iterator()
    }

    public operator func !=(that: Elements): Bool {
        return !(this == that)
    }

    public operator func ==(that: Elements): Bool {
        if (this.elementArr.size != that.elementArr.size) {
            return false
        }
        for (i in 0..this.elementArr.size) {
            if (this.elementArr[i] != that.elementArr[i]) {
                return false
            }
        }
        return true
    }
}

class ArraySet<T> where T <: Hashable & Equatable<T> {
    let set: HashSet<T> = HashSet<T>()
    let arr: ArrayList<T> = ArrayList<T>()
    func put(e: T): Bool {
        if (set.put(e)) {
            arr.append(e)
            return true
        }
        return false
    }
    func putAll(eles: Collection<T>): Unit {
        for (e in eles) {
            put(e)
        }
    }
}
