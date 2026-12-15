// Generated Code Do Not Modify
namespace org\allbinary\business\time\modified;

class TimeLastModified extends \org\allbinary\business\time\Time {
    public static bool $jci_TimeLastModified = false;

    public static function jclinit(): void {
        if (self::$jci_TimeLastModified) {
            return;
        }
        self::$jci_TimeLastModified = true;
    }

    public function initFields_TimeLastModified(): this {
        return $this;
    }
    public function jinit_TimeLastModified_1_String(dynamic $time): this {
        $this->jinit_Time_1(\java\lang\Long::parseLong_1($time));
        $this->initFields_TimeLastModified();
        return $this;
    }
    public function jinit_TimeLastModified_1_long(int $time): this {
        $this->jinit_Time_1($time);
        $this->initFields_TimeLastModified();
        return $this;
    }
    public function jinit_TimeLastModified_1(mixed $a1): this {
        if (\JR::isInt($a1)) {
            return $this->jinit_TimeLastModified_1_long(\JR::asInt($a1));
        }
        if ((\JR::isStr($a1) || $a1 === null)) {
            return $this->jinit_TimeLastModified_1_String(\JR::dyn($a1));
        }
        return $this->jinit_TimeLastModified_1_long(\JR::asInt($a1));
    }
}

<<__DynamicallyCallable>>
function jclinit_TimeLastModified(): void {
    \org\allbinary\business\time\modified\TimeLastModified::jclinit();
}

