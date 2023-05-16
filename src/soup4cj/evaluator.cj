package soup4cj

/*
 * Evaluates that an element matches the selector.
 */
public abstract class Evaluator <: ToString {
    protected init() {}

    /*
     * Test if the element meets the evaluator's requirements.
     *
     * @param root    Root of the matching subtree
     * @param element tested element
     * @return Returns true if the requirements are met or false otherwise
     */
    public func matches(root: ?Element, element: Element): Bool
}

/*
 * Evaluator for tag name
 */
class EvaluatorTag <: Evaluator {
    private var tagName: String

    init(tagName: String) {
        this.tagName = tagName
    }

    public override func matches(root: ?Element, element: Element): Bool {
        return (element.normalName().equals(tagName))
    }

    public func toString(): String {
        return tagName
    }
}