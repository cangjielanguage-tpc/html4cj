/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights resvered.
 */
package html4cj

/*
 * A Character Data node, to support CDATA sections.
 */
public class CDataNode <: TextNode {
    public init(text: String) {
        super(text)
    }

    public override func nodeName(): String {
        return "#cdata"
    }

    /*
     * Get the unencoded, non-normalized text content of this CDataNode.
     *
     * @return unencoded, non-normalized text
     */
    public override func text(): String {
        return getWholeText()
    }

    protected override func outerHtmlHead(accum: StringBuilder, depth: Int64, out: DocumentOutputSettings): Unit {
        (depth, out)
        accum.append("<![CDATA[")
        accum.append(getWholeText())
    }

    protected override func outerHtmlTail(accum: StringBuilder, depth: Int64, out: DocumentOutputSettings): Unit {
        (depth, out)
        accum.append("]]>")
    }

    public override func clone(): CDataNode {
        return (super.clone() as CDataNode)()
    }
}
