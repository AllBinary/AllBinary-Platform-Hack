// Generated Code Do Not Modify
namespace org\allbinary\time;

class GameTickTimeDelayHelper extends \java\lang\Object_ {
    public int $timeDelta = 0;
    public int $startTime = 0;
    public int $lastStartTime = 0;
    public static bool $jci_GameTickTimeDelayHelper = false;

    public static function jclinit(): void {
        if (self::$jci_GameTickTimeDelayHelper) {
            return;
        }
        self::$jci_GameTickTimeDelayHelper = true;
    }

    public function initFields_GameTickTimeDelayHelper(): this {
        return $this;
    }
    public function jinit_GameTickTimeDelayHelper_1(int $startTime): this {
        $this->jinit_Object_0();
        $this->initFields_GameTickTimeDelayHelper();
        $this->startTime = $startTime;
        $this->lastStartTime = 0;
        return $this;
    }
    public function setStartTime_0(): int {
        $this->startTime = \java\lang\System::currentTimeMillis_0();
        return $this->startTime;
    }
    public function loop_0(): void {
        if (($this->lastStartTime == \java\lang\Long::$MIN_VALUE)) {
            $this->timeDelta = 0;
        } else {
            $this->timeDelta = \JR::lsub(\java\lang\System::currentTimeMillis_0(), $this->lastStartTime);
        }
    }
    public function getTimeFromStart_0(): int {
        return \JR::lsub($this->startTime, $this->lastStartTime);
    }
}

<<__DynamicallyCallable>>
function jclinit_GameTickTimeDelayHelper(): void {
    \org\allbinary\time\GameTickTimeDelayHelper::jclinit();
}

