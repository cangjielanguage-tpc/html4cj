// 3rd_party_lib:html4cj/build/html4cj
// 3rd_party_lib_ohos:html4cj/build/aarch64-linux-ohos/html4cj
from html4cj import html4cj.*
from std import unittest.*
from std import collection.*
from std import math.*

@Test
public class ParseErrorListTrackingTest {

    @TestCase
    func parseErrorListTracking01(): Unit {
        let errors: ParseErrorList = ParseErrorList.tracking(-1)
        @Assert(0, errors.size)
    }

    @TestCase
    func parseErrorListTracking02(): Unit {
        let errors: ParseErrorList = ParseErrorList.tracking(0)
        @Assert(0, errors.size)
    }

    @TestCase
    func parseErrorListTracking03(): Unit {
        let errors: ParseErrorList = ParseErrorList.tracking(20)
        @Assert(0, errors.size)
    }

    @TestCase
    func parseErrorListTracking04(): Unit {
        let errors: ParseErrorList = ParseErrorList.tracking(Int64.Max)
        @Assert(0, errors.size)
    }
}