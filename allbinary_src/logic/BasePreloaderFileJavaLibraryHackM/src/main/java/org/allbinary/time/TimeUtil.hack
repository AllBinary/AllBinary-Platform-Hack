// Generated Code Do Not Modify
namespace org\allbinary\time;

class TimeUtil extends \java\lang\Object_ {
    public static bool $jci_TimeUtil = false;
    public static dynamic $instance = null;
    public static dynamic $calendar = null;

    public static function jclinit(): void {
        if (self::$jci_TimeUtil) {
            return;
        }
        self::$jci_TimeUtil = true;
        self::$instance = (new \org\allbinary\time\TimeUtil())->jinit_TimeUtil_0();
        self::$calendar = \java\util\Calendar::getInstance_0();
    }

    public function initFields_TimeUtil(): this {
        return $this;
    }

    public function jinit_TimeUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TimeUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setCalendar_5(dynamic $calendar, dynamic $yearString, dynamic $monthString, dynamic $dayString, dynamic $hourString): void {
        $year = \JN::intValue_0(\JR::box('Integer', $yearString));
        $month = \JN::intValue_0(\JR::box('Integer', $monthString));
        $day = \JN::intValue_0(\JR::box('Integer', $dayString));
        $hour = \JN::intValue_0(\JR::box('Integer', $hourString));
        $calendar->set_5($year, $month, $day, $hour, 0);
    }
    public function setCalendarWithTime_7(dynamic $calendar, dynamic $yearString, dynamic $monthString, dynamic $dayString, dynamic $hourString, dynamic $minuteString, dynamic $secondString): void {
        $year = \JN::intValue_0(\JR::box('Integer', $yearString));
        $month = \JN::intValue_0(\JR::box('Integer', $monthString));
        $day = \JN::intValue_0(\JR::box('Integer', $dayString));
        $hour = \JN::intValue_0(\JR::box('Integer', $hourString));
        $minute = \JN::intValue_0(\JR::box('Integer', $minuteString));
        $second = \JN::intValue_0(\JR::box('Integer', $secondString));
        $calendar->set_6($year, $month, $day, $hour, $minute, $second);
    }
    public function setExpirationCalendar_7(dynamic $calendar, dynamic $yearsString, dynamic $monthsString, dynamic $daysString, dynamic $hoursString, dynamic $minutesString, dynamic $secondsString): void {
        $year = \JR::i32($calendar->get_1(\java\util\Calendar::$YEAR) + \JN::intValue_0(\JR::box('Integer', $yearsString)));
        $month = \JR::i32($calendar->get_1(\java\util\Calendar::$MONTH) + \JN::intValue_0(\JR::box('Integer', $monthsString)));
        $day = \JR::i32($calendar->get_1(\java\util\Calendar::$DAY_OF_MONTH) + \JN::intValue_0(\JR::box('Integer', $daysString)));
        $hour = \JR::i32($calendar->get_1(\java\util\Calendar::$HOUR) + \JN::intValue_0(\JR::box('Integer', $hoursString)));
        $minute = \JR::i32($calendar->get_1(\java\util\Calendar::$MINUTE) + \JN::intValue_0(\JR::box('Integer', $minutesString)));
        $second = \JR::i32($calendar->get_1(\java\util\Calendar::$SECOND) + \JN::intValue_0(\JR::box('Integer', $secondsString)));
        $calendar->set_6($year, $month, $day, $hour, $minute, $second);
    }
    public function getTotalTime_6(dynamic $yearString, dynamic $monthString, dynamic $dayString, dynamic $hourString, dynamic $minuteString, dynamic $secondString): int {
        $time = self::$calendar->getTimeInMillis_0();
        $this->setExpirationCalendar_7(self::$calendar, $yearString, $monthString, $dayString, $hourString, $minuteString, $secondString);
        $timeDelta = self::$calendar->getTimeInMillis_0();
        return \JR::lsub($timeDelta, $time);
    }
}

<<__DynamicallyCallable>>
function jclinit_TimeUtil(): void {
    \org\allbinary\time\TimeUtil::jclinit();
}

