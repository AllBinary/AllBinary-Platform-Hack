// Generated Code Do Not Modify
namespace org\allbinary\time;

class TimeTypeTest extends \java\lang\Object_ {
    public static bool $jci_TimeTypeTest = false;

    public static function jclinit(): void {
        if (self::$jci_TimeTypeTest) {
            return;
        }
        self::$jci_TimeTypeTest = true;
    }

    public function initFields_TimeTypeTest(): this {
        return $this;
    }

    public function jinit_TimeTypeTest_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TimeTypeTest();
        return $this;
    }
    public static function millisForHourLocal_1(int $hour): int {
        $cal = \java\util\Calendar::getInstance_0();
        $cal->set_2(\java\util\Calendar::$HOUR_OF_DAY, $hour);
        $cal->set_2(\java\util\Calendar::$MINUTE, 0);
        $cal->set_2(\java\util\Calendar::$SECOND, 0);
        $cal->set_2(\java\util\Calendar::$MILLISECOND, 0);
        return $cal->getTimeInMillis_0();
    }
    public function isNight_returnsTrue_for_hours_less_than_6_0(): void {
        /* Otherwise - statement - ForEachStmt */
    }
    public function isNight_returnsTrue_for_hours_greater_than_18_0(): void {
        /* Otherwise - statement - ForEachStmt */
    }
    public function isNight_returnsFalse_for_boundary_hours_6_and_18_0(): void {
        /* Otherwise - statement - ForEachStmt */
    }
    public function getNightOrDay_returns_expected_label_0(): void {
        $nightUtil = (new \org\allbinary\time\TimeTypeTest_TestableTimeTypeUtil())->jinit_TimeTypeTest_TestableTimeTypeUtil_1(0);
        \org\junit\jupiter\api\Assertions::assertEquals_2($nightUtil->NIGHT, $nightUtil->getNightOrDay_0());
        $dayUtil = (new \org\allbinary\time\TimeTypeTest_TestableTimeTypeUtil())->jinit_TimeTypeTest_TestableTimeTypeUtil_1(12);
        \org\junit\jupiter\api\Assertions::assertEquals_2($dayUtil->DAY, $dayUtil->getNightOrDay_0());
    }
    public function getHourOfDay_long_converts_epoch_to_local_hour_0(): void {
        $util = (new \org\allbinary\time\TimeTypeUtil())->jinit_TimeTypeUtil_0();
        /* Otherwise - statement - ForEachStmt */
    }
    public function isNight_long_expected_ranges_0(): void {
        $util = (new \org\allbinary\time\TimeTypeUtil())->jinit_TimeTypeUtil_0();
        /* Otherwise - statement - ForEachStmt */
        /* Otherwise - statement - ForEachStmt */
    }
    public function getNightOrDay_long_consistency_0(): void {
        $util = (new \org\allbinary\time\TimeTypeUtil())->jinit_TimeTypeUtil_0();
        $nightMillis = \org\allbinary\time\TimeTypeTest::millisForHourLocal_1(0);
        $dayMillis = \org\allbinary\time\TimeTypeTest::millisForHourLocal_1(12);
        \org\junit\jupiter\api\Assertions::assertEquals_2($util->NIGHT, $util->getNightOrDay_1($nightMillis));
        \org\junit\jupiter\api\Assertions::assertEquals_2($util->DAY, $util->getNightOrDay_1($dayMillis));
    }
    public function boundaries_day_for_long_based_api_0(): void {
        $util = (new \org\allbinary\time\TimeTypeUtil())->jinit_TimeTypeUtil_0();
        /* Otherwise - statement - ForEachStmt */
    }
    public function constants_accessible_and_stable_0(): void {
        $util = (new \org\allbinary\time\TimeTypeUtil())->jinit_TimeTypeUtil_0();
        \org\junit\jupiter\api\Assertions::assertEquals_2('Night', $util->NIGHT);
        \org\junit\jupiter\api\Assertions::assertEquals_2('Day', $util->DAY);
    }
    public function getInstance_returns_same_singleton_0(): void {
        $a = \org\allbinary\time\TimeTypeUtil::getInstance_0();
        $b = \org\allbinary\time\TimeTypeUtil::getInstance_0();
        \org\junit\jupiter\api\Assertions::assertSame_2($a, $b);
    }
}

class TimeTypeTest_TestableTimeTypeUtil extends \org\allbinary\time\TimeTypeUtil {
    public int $hour = 0;
    public static bool $jci_TimeTypeTest_TestableTimeTypeUtil = false;

    public static function jclinit(): void {
        if (self::$jci_TimeTypeTest_TestableTimeTypeUtil) {
            return;
        }
        self::$jci_TimeTypeTest_TestableTimeTypeUtil = true;
    }

    public function initFields_TimeTypeTest_TestableTimeTypeUtil(): this {
        return $this;
    }
        public function jinit_TimeTypeTest_TestableTimeTypeUtil_1(int $hour): this {
            $this->jinit_TimeTypeUtil_0();
            $this->initFields_TimeTypeTest_TestableTimeTypeUtil();
            $this->hour = $hour;
            return $this;
        }
        public function getHourOfDay_0(): int {
            return $this->hour;
        }
}

<<__DynamicallyCallable>>
function jclinit_TimeTypeTest(): void {
    \org\allbinary\time\TimeTypeTest::jclinit();
    \org\allbinary\time\TimeTypeTest_TestableTimeTypeUtil::jclinit();
}

