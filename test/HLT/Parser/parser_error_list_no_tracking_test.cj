// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParseErrorListNoTrackingTest {
    @TestCase
    func parseErrorListNoTracking01(): Unit {
        let errors: ParseErrorList = ParseErrorList.noTracking()
        @Assert(0, errors.size)
    }
}