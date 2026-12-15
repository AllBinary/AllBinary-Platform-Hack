// Generated Code Do Not Modify
namespace org\allbinary\business\time;

class Time extends \java\lang\Object_ {
    public dynamic $timeLong = null;
    public static bool $jci_Time = false;

    public static function jclinit(): void {
        if (self::$jci_Time) {
            return;
        }
        self::$jci_Time = true;
    }

    public function initFields_Time(): this {
        return $this;
    }
    public function jinit_Time_1_String(dynamic $time): this {
        $this->jinit_Object_0();
        $this->initFields_Time();
        $this->timeLong = \JR::box('Long', $time);
        return $this;
    }
    public function jinit_Time_1_long(int $time): this {
        $this->jinit_Object_0();
        $this->initFields_Time();
        $this->timeLong = \JR::box('Long', $time);
        return $this;
    }
    public function getLong_0(): dynamic {
        return $this->timeLong;
    }
    public function getlong_0(): int {
        return \JN::longValue_0($this->timeLong);
    }
    public function toString_0(): dynamic {
        return \JN::toString_0($this->getLong_0());
    }
    public function jinit_Time_1(mixed $a1): this {
        if (\JR::isInt($a1)) {
            return $this->jinit_Time_1_long(\JR::asInt($a1));
        }
        if ((\JR::isStr($a1) || $a1 === null)) {
            return $this->jinit_Time_1_String(\JR::dyn($a1));
        }
        return $this->jinit_Time_1_long(\JR::asInt($a1));
    }
}

<<__DynamicallyCallable>>
function jclinit_Time(): void {
    \org\allbinary\business\time\Time::jclinit();
}

