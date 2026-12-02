// Generated Code Do Not Modify
namespace org\allbinary\animation;

class NullRotationAnimation extends \org\allbinary\animation\RotationAnimation {
    public static bool $jci_NullRotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_NullRotationAnimation) {
            return;
        }
        self::$jci_NullRotationAnimation = true;
    }

    public function initFields_NullRotationAnimation(): this {
        return $this;
    }
    public static function createTotalAngle_3(dynamic $angleInfo, int $totalAngle, dynamic $animationBehavior): dynamic {
        return (new \org\allbinary\animation\NullRotationAnimation())->jinit_NullRotationAnimation_3($angleInfo, \org\allbinary\util\CircularIndexUtil::createInstance_1(\JR::idiv($totalAngle, $angleInfo->getAngleIncrementInfo_0()->getAngleIncrement_0())), $animationBehavior);
    }
    public static function createQuarter_1(dynamic $animationBehavior): dynamic {
        return (new \org\allbinary\animation\NullRotationAnimation())->jinit_NullRotationAnimation_3(\org\allbinary\math\AngleInfo::getInstance_1(\org\allbinary\math\AngleFactory::getInstance_0()->QUARTER_TOTAL_ANGLE), \org\allbinary\util\CircularIndexUtil::createInstance_1(4), $animationBehavior);
    }
    public function jinit_NullRotationAnimation_3(dynamic $angleInfo, dynamic $circularIndexUtil, dynamic $animationBehavior): this {
        $this->jinit_RotationAnimation_3($angleInfo, $circularIndexUtil, $animationBehavior);
        $this->initFields_NullRotationAnimation();
        return $this;
    }
    public function getAnimationSize_0(): int {
        return 0;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullRotationAnimation(): void {
    \org\allbinary\animation\NullRotationAnimation::jclinit();
}

