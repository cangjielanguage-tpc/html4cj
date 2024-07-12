/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights resvered.
 */
package html4cj

public class PseudoTextElement <: Element {
    public init(tag: Tag, baseUri: String, attributes: Attributes) {
        super(tag, baseUri, attributes)
    }

    protected override func outerHtmlHead(accum: StringBuilder, depth: Int64, out: DocumentOutputSettings): Unit {(accum, depth, out)}

    protected override func outerHtmlTail(accum: StringBuilder, depth: Int64, out: DocumentOutputSettings): Unit {(accum, depth, out)}
}
