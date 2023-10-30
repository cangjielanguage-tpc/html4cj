// 3rd_party_lib:html4cj/build/html4cj
// 3rd_party_lib_ohos:html4cj/build/aarch64-linux-ohos/html4cj
from html4cj import html4cj.*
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
