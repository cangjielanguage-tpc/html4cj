package soup4cj

/*
 * An HTML Element consists of a tag name, attributes, and child nodes (including text nodes and other elements).
 * From an Element, you can extract data, traverse the node graph, and manipulate the HTML.
 */
public open class Element <: Node & Equatable<Element> {
    private let EmptyChildren: ArrayList<Element> = ArrayList<Element>()

    private let classSplit: Regex = Regex("\\s+")

    private let BaseUriKey: String = Attributes.internalKey("baseUri")

    var tagValue: Tag

    var childNodesValue: ArrayList<Node>

    // field is nullable but all methods for attributes are non-null
    var attributesValue: ?Attributes

    /*
     * Create a new, standalone element.
     *
     * @param tag tag name
     */
    public init(tag: String) {
        this(Tag.valueOf(tag), "", None)
    }

    /*
     * Create a new, standalone Element. (Standalone in that it has no parent.)
     *
     * @param tag tag of this element
     * @param baseUri the base URI (optional, may be null to inherit from parent, or "" to clear parent's)
     * @param attributes initial attributes (optional, may be null)
     */
    public init(tag: Tag, baseUri: ?String, attributesValue: ?Attributes) {
        this.childNodesValue = EmptyNodes
        this.attributesValue = attributesValue
        this.tagValue = tag
        if (baseUri != None) {
            if (this.attributesValue == None) {
                // not using hasAttributes, as doesn't clear warning
                this.attributesValue = Attributes()
            }
            this.attributesValue().put(BaseUriKey, baseUri)
        }
    }

    /*
     * Create a new Element from a Tag and a base URI.
     *
     * @param tag element tag
     * @param baseUri the base URI of this element. Optional, and will inherit from its parent, if any.
     */
    public init(tag: Tag, baseUri: ?String) {
        this(tag, baseUri, None)
    }

    /*
     * Internal test to check if a nodelist object has been created.
     */
    protected func hasChildNodes(): Bool {
        return childNodesValue != EmptyNodes
    }

    protected func ensureChildNodes(): ArrayList<Node> {
        if (childNodesValue == EmptyNodes) {
            childNodesValue = ArrayList<Node>(4)
        }
        return childNodesValue
    }

    protected override func hasAttributes(): Bool {
        return attributesValue != None
    }

    public override func attributes(): Attributes {
        if (attributesValue == None) {
            // not using hasAttributes, as doesn't clear warning
            attributesValue = Attributes()
        }
        return attributesValue()
    }

    public override func baseUri(): String {
        return searchUpForAttribute(this, BaseUriKey)
    }

    private static func searchUpForAttribute(start: ?Element, key: String): String {
        var el: ?Element = start
        while (el != None) {
            if (el().attributesValue != None && el().attributesValue().hasKey(key)) {
                return el().attributesValue().get(key)
            }
            el = el().parentElement()
        }
        return ""
    }

    protected override func doSetBaseUri(baseUri: String): Unit {
        attributes().put(BaseUriKey, baseUri)
    }

    public override func childNodeSize(): Int64 {
        return childNodesValue.size
    }

    public open override func nodeName(): String {
        return tagValue.getName()
    }

    /*
     * Get the name of the tag for this element.
     *
     * @return the tag name
     */
    public func tagName(): String {
        return tagValue.getName()
    }

    /*
     * Get the normalized name of this Element's tag. This will always be the lower-cased version of the tag, regardless
     * of the tag case preserving setting of the parser.
     *
     * @return normal name
     */
    public override func normalName(): String {
        return tagValue.normalName()
    }

    /*
     * Get the Tag for this element.
     *
     * @return the tag object
     */
    public func tag(): Tag {
        return tagValue
    }

    /*
     * Test if this element is a block-level element.
     *
     * @return true if block, false if not (and thus inline)
     */
    public func isBlock(): Bool {
        return tagValue.isBlock()
    }

    /*
     * Get the id attribute of this element.
     *
     * @return The id attribute, if present, or an empty string if not.
     */
    public func id(): String {
        return match (attributesValue) {
            case None => ""
            case Some(v) => v.getIgnoreCase("id")
        }
    }

    /*
     * Set the id attribute of this element.
     *
     * @param id the ID value to use
     * @return this Element, for chaining
     */
    public func id(id: String): Element {
        attr("id", id)
        return this
    }

    /*
     * Set an attribute value on this element. If this element already has an attribute with the
     * key, its value is updated; otherwise, a new attribute is added.
     *
     * @return this element
     */
    public func attr(attributeKey: String, attributeValue: String): Element {
        super.attr(attributeKey, attributeValue)
        return this
    }

    /*
     * Set a boolean attribute value on this element.
     *
     * @param attributeKey the attribute key
     * @param attributeValue the attribute value
     * @return this element
     */
    public func attr(attributeKey: String, attributeValue: Bool): Element {
        attributes().put(attributeKey, attributeValue)
        return this
    }

    /*
     * Get this element's HTML5 custom data attributes. Each attribute in the element that has a key
     * starting with "data-" is included the dataset.
     *
     * @return a map of key=value custom data attributes.
     */
    public func dataset(): Iterator<(String, ?String)> {
        return attributes().dataset()
    }

    public func parentElement(): ?Element {
        match (parentNodeAll) {
            case Some(v: Element) => return v
            case _ => return None
        }
    }

    /*
     * Get a child element of this element, by its 0-based index number.
     *
     * @param index the index number of the element to retrieve
     * @return the child element
     */
    public func child(index: Int64): Element {
        return childElementsList()[index]
    }

    /*
     * Get the number of child nodes of this element that are elements.
     *
     * @return the number of child nodes that are elements
     */
    public func childrenSize(): Int64 {
        return childElementsList().size
    }

    /*
     * Maintains a shadow copy of this element's child elements. If the nodelist is changed, this cache is invalidated.
     *
     * @return a list of child elements
     */
    func childElementsList(): ArrayList<Element> {
        if (childNodeSize() == 0) {
            // short circuit creating empty
            return EmptyChildren
        }
        var children: ArrayList<Element>
        let size: Int64 = childNodesValue.size
        children = ArrayList<Element>(size)
        for (i in 0..size) {
            let node: Node = childNodesValue[i]
            match (node) {
                case v: Element => children.append(v)
                case _ => ()
            }
        }
        return children
    }

    /*
     * Insert a node to the end of this Element's children. The incoming node will be re-parented.
     *
     * @param child node to add.
     * @return this Element, for chaining
     */
    public func appendChild(child: Node): Element {
        // was - Node#addChildren(child). short-circuits an array create and a loop.
        reparentChild(child)
        ensureChildNodes()
        childNodesValue.append(child)
        child.setSiblingIndex(childNodesValue.size - 1)
        return this
    }

    /*
     * Insert the given nodes to the end of this Element's children.
     *
     * @param children nodes to add
     * @return this Element, for chaining
     */
    public func appendChildren(children: Collection<Node>): Element {
        insertChildren(-1, children)
        return this
    }

    /*
     * Add this element to the supplied parent element, as its next child.
     *
     * @param parent element to which this element will be appended
     * @return this element, so that you can continue modifying the element
     */
    public func appendTo(parent: Element): Element {
        parent.appendChild(this)
        return this
    }

    /*
     * Add a node to the start of this element's children.
     *
     * @param child node to add.
     * @return this element, so that you can add more child nodes or elements.
     */
    public func prependChild(child: Node): Element {
        addChildren(0, child)
        return this
    }

    /*
     * Insert the given nodes to the start of this Element's children.
     *
     * @param children nodes to add
     * @return this Element, for chaining
     */
    public func prependChildren(children: Collection<Node>): Element {
        insertChildren(0, children)
        return this
    }

    /*
     * Inserts the given child nodes into this element at the specified index. Current nodes will be shifted to the
     * right. The inserted nodes will be moved from their current parent. To prevent moving, copy the nodes first.
     *
     * @param index 0-based index to insert children at. Specify 0 to insert at the start, -1 at the end
     * @param children child nodes to insert
     * @return this element, for chaining.
     */
    public func insertChildren(index: Int64, children: Collection<Node>): Element {
        Validate.notNull(children, "Children collection to be inserted must not be null.")
        var currentSize: Int64 = childNodeSize()
        var indexNew: Int64 = index

        // roll around
        if (indexNew < 0) {
            indexNew += currentSize + 1
        }
        Validate.isTrue(indexNew >= 0 && indexNew <= currentSize, "Insert position out of bounds.")
        var nodeArray: Array<Node> = Array<Node>(children)
        addChildren(indexNew, nodeArray)
        return this
    }

    /*
     * Inserts the given child nodes into this element at the specified index. Current nodes will be shifted to the
     * right. The inserted nodes will be moved from their current parent. To prevent moving, copy the nodes first.
     *
     * @param index 0-based index to insert children at. Specify 0 to insert at the start, -1 at the end
     * @param children child nodes to insert
     * @return this element, for chaining.
     */
    public func insertChildren(index: Int64, children: Array<Node>): Element {
        Validate.notNull(children, "Children collection to be inserted must not be null.")
        var currentSize: Int64 = childNodeSize()
        var indexNew: Int64 = index

        // roll around
        if (indexNew < 0) {
            indexNew += currentSize + 1
        }
        Validate.isTrue(indexNew >= 0 && indexNew <= currentSize, "Insert position out of bounds.")

        addChildren(indexNew, children)
        return this
    }

    /*
     * Insert the specified node into the DOM before this node (as a preceding sibling).
     *
     * @param node to add before this element
     * @return this Element, for chaining
     */
    public override func before(node: Node): Element {
        return (super.before(node) as Element)()
    }

    /*
     * Insert the specified node into the DOM after this node (as a following sibling).
     * @param node to add after this element
     * @return this element, for chaining
     * @see #before(Node)
     */
    public override func after(node: Node): Element {
        return (super.after(node) as Element)()
    }

    /*
     * Remove all the element's child nodes. Any attributes are left as-is.
     *
     * @return this element
     */
    public override func empty(): Element {
        childNodesValue.clear()
        return this
    }

    /*
     * Get the source range (start and end positions) of the end (closing) tag for this Element. Position tracking must be enabled prior to parsing the content.
     *
     * @return the range of the closing tag for this element, if it was explicitly closed in the source.
     */
    public func endSourceRange(): SrcRange {
        return SrcRange.of(this, false)
    }

    func shouldIndent(out: DocumentOutputSettings): Bool {
        return out.prettyPrint() && isFormatAsBlock(out) && !isInlineable(out)
    }

    protected open override func outerHtmlHead(accum: StringBuilder, depth: Int64, out: DocumentOutputSettings): Unit {
        if (shouldIndent(out)) {
            if (accum.size > 0) {
                indent(accum, depth, out)
            }
        }
        accum.append('<').append(tagName())
        if (attributesValue != None) {
            attributesValue().html(accum, out)
        }

        // selfclosing includes unknown tags, isEmpty defines tags that are always empty
        if (childNodesValue.isEmpty() && tagValue.isSelfClosing()) {
            if (out.syntax() == Syntax.htmlSyntax && tagValue.isEmpty()) {
                accum.append('>')
            } else {
                // <img> in html, <img /> in xml
                accum.append(" />")
            }
        } else {
            accum.append('>')
        }
    }

    protected open override func outerHtmlTail(accum: StringBuilder, depth: Int64, out: DocumentOutputSettings): Unit {
        if (!(childNodesValue.isEmpty() && tagValue.isSelfClosing())) {
            if (out.prettyPrint() && (!childNodesValue.isEmpty() && (tagValue.formatAsBlock() || (out.outline() && (childNodesValue.
            size > 1 || (childNodesValue.size == 1 && (childNodesValue[0] is Element))))))) {
                indent(accum, depth, out)
            }
            accum.append("</").append(tagName()).append('>')
        }
    }

    public override func clearAttributes(): Element {
        if (attributesValue != None) {
            super.clearAttributes()
            attributesValue = None
        }
        return this
    }

    public override func removeAttr(attributeKey: String): Element {
        var element: Element = (super.removeAttr(attributeKey) as Element)()
        return element
    }

    public override func root(): Element {
        // probably a document, but always at least an element 
        var element: Element = (super.root() as Element)()
        return element
    }

    private func isFormatAsBlock(out: DocumentOutputSettings): Bool {
        return tagValue.formatAsBlock() || (parent() != None && (parent()() as Element)().tag().formatAsBlock()) ||
            out.outline()
    }

    private func isInlineable(out: DocumentOutputSettings): Bool {
        return tag().isInline() && (parent() == None || (parent()() as Element)().isBlock()) && previousSibling() != None&&
            !out.outline()
    }

    public operator func !=(that: Element): Bool {
        return !(this == that)
    }

    public operator func ==(that: Element): Bool {
        return refEq(this, that)
    }
}
