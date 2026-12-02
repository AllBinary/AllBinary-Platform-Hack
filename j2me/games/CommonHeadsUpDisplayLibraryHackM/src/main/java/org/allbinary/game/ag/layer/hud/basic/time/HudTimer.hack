// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic\time;

class HudTimer extends \java\lang\Object_ {
    public int $startTime = 0;
    public int $hundredthTime = 0;
    public int $maxTime = 0;
    public int $modifier = 0;
    public dynamic $hundrethsString = null;
    public int $totalDigits = 0;
    public dynamic $primitiveLongUtil = null;
    public dynamic $MAX = null;
    public dynamic $gameTickTimeDelayHelper = null;
    public static bool $jci_HudTimer = false;

    public static function jclinit(): void {
        if (self::$jci_HudTimer) {
            return;
        }
        self::$jci_HudTimer = true;
    }

    public function initFields_HudTimer(): this {
        $this->startTime = -1;
        $this->hundrethsString = \org\allbinary\logic\math\PrimitiveLongSingleton::getInstance_0()->ZERO;
        $this->totalDigits = 1;
        $this->MAX = \JR::arr(vec[76, 79, 76]);
        $this->gameTickTimeDelayHelper = \org\allbinary\time\GameTickTimeDelayHelperFactory::getInstance_0();
        return $this;
    }
    public function jinit_HudTimer_1(int $maxTime): this {
        $this->jinit_Object_0();
        $this->initFields_HudTimer();
        $this->primitiveLongUtil = \org\allbinary\logic\math\PrimitiveLongUtil::createPowerOfTen_1($maxTime);
        $this->maxTime = $maxTime;
        return $this;
    }
    public function start_0(): void {
        $this->hundredthTime = 0;
        $this->startTime = $this->gameTickTimeDelayHelper->startTime;
    }
    public function get_0(): int {
        return $this->hundredthTime;
    }
    public function update_0(): void {
        $lastLowerTime = $this->hundredthTime;
        $currentTime = (\JR::arith('MINUS', (\JR::arith('PLUS', $this->modifier, $this->gameTickTimeDelayHelper->startTime)), $this->startTime));
        if (($currentTime < 0)) {
            $currentTime = 0;
        }
        $this->hundredthTime = \JR::ldiv($currentTime, 100);
        if (($this->hundredthTime >= $this->maxTime)) {
            if (($this->startTime > 0)) {
                $this->hundrethsString = $this->MAX;
            }
        } else if (($lastLowerTime != $this->hundredthTime)) {
            $this->hundrethsString = $this->primitiveLongUtil->getCharArray_1(\JR::i32($this->hundredthTime));
            $this->totalDigits = $this->primitiveLongUtil->getCurrentTotalDigits_0();
        }
    }
    public function reduce_1(int $value): void {
        $this->modifier = \JR::lsub($this->modifier, $value);
    }
    public function add_1(int $value): void {
        $this->modifier = \JR::ladd($this->modifier, $value);
    }
    public function getTimeChars_0(): dynamic {
        return $this->hundrethsString;
    }
    public function getCurrentTotalDigits_0(): int {
        return $this->totalDigits;
    }
}

<<__DynamicallyCallable>>
function jclinit_HudTimer(): void {
    \org\allbinary\game\ag\layer\hud\basic\time\HudTimer::jclinit();
}

