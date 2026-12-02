// Generated Code Do Not Modify
namespace org\allbinary\animation;

class TimedVectorAnimation extends \org\allbinary\animation\VectorAnimation {
    public dynamic $timeElapsedHelper = null;
    public static bool $jci_TimedVectorAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_TimedVectorAnimation) {
            return;
        }
        self::$jci_TimedVectorAnimation = true;
    }

    public function initFields_TimedVectorAnimation(): this {
        $this->timeElapsedHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(200);
        return $this;
    }
    public function jinit_TimedVectorAnimation_3(dynamic $currentPoints, dynamic $basicColor, dynamic $animationBehavior): this {
        $this->jinit_VectorAnimation_3($currentPoints, $basicColor, $animationBehavior);
        $this->initFields_TimedVectorAnimation();
        return $this;
    }
    public function nextFrame_0(): void {
        if ($this->timeElapsedHelper->isTime_1(\org\allbinary\time\GameTickTimeDelayHelperFactory::getInstance_0()->startTime)) {
            parent::nextFrame_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TimedVectorAnimation(): void {
    \org\allbinary\animation\TimedVectorAnimation::jclinit();
}

