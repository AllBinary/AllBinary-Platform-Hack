// Generated Code Do Not Modify
namespace org\allbinary\business\time\created;

class TimeCreated extends \org\allbinary\business\time\Time {
    public static bool $jci_TimeCreated = false;

    public static function jclinit(): void {
        if (self::$jci_TimeCreated) {
            return;
        }
        self::$jci_TimeCreated = true;
    }

    public function initFields_TimeCreated(): this {
        return $this;
    }
    public function jinit_TimeCreated_1_String(dynamic $time): this {
        $this->jinit_Time_1(\java\lang\Long::parseLong_1($time));
        $this->initFields_TimeCreated();
        return $this;
    }
    public function jinit_TimeCreated_1_long(int $time): this {
        $this->jinit_Time_1($time);
        $this->initFields_TimeCreated();
        return $this;
    }
    public function jinit_TimeCreated_1(mixed $a1): this {
        if (\JR::isInt($a1)) {
            return $this->jinit_TimeCreated_1_long(\JR::asInt($a1));
        }
        if ((\JR::isStr($a1) || $a1 === null)) {
            return $this->jinit_TimeCreated_1_String(\JR::dyn($a1));
        }
        return $this->jinit_TimeCreated_1_long(\JR::asInt($a1));
    }
}

<<__DynamicallyCallable>>
function jclinit_TimeCreated(): void {
    \org\allbinary\business\time\created\TimeCreated::jclinit();
}

