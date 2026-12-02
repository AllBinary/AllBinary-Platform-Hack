// Generated Code Do Not Modify
namespace org\allbinary\time;

class NoTimeDelayHelper extends \org\allbinary\time\TimeDelayHelper {
    public static bool $jci_NoTimeDelayHelper = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_NoTimeDelayHelper) {
            return;
        }
        self::$jci_NoTimeDelayHelper = true;
        self::$SINGLETON = (new \org\allbinary\time\NoTimeDelayHelper())->jinit_NoTimeDelayHelper_0();
    }

    public function initFields_NoTimeDelayHelper(): this {
        return $this;
    }
    public function jinit_NoTimeDelayHelper_0(): this {
        $this->jinit_TimeDelayHelper_1(0);
        $this->initFields_NoTimeDelayHelper();
        return $this;
    }
    public function isTimeTNT_0(): bool {
        return true;
    }
    public function isTimeSinceTNT_1(int $delay): bool {
        return true;
    }
    public function isTime_1(int $currentTime): bool {
        return true;
    }
    public function isTimeSince_2(int $delay, int $currentTime): bool {
        return true;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoTimeDelayHelper(): void {
    \org\allbinary\time\NoTimeDelayHelper::jclinit();
}

