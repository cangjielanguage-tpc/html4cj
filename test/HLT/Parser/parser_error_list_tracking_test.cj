// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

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