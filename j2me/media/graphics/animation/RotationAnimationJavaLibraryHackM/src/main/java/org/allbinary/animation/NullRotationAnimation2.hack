// Generated Code Do Not Modify
namespace org\allbinary\animation;

class NullRotationAnimation2 extends \org\allbinary\animation\NullRotationAnimation {
    public static bool $jci_NullRotationAnimation2 = false;

    public static function jclinit(): void {
        if (self::$jci_NullRotationAnimation2) {
            return;
        }
        self::$jci_NullRotationAnimation2 = true;
    }

    public function initFields_NullRotationAnimation2(): this {
        return $this;
    }
    public function jinit_NullRotationAnimation2_0(): this {
        $this->jinit_NullRotationAnimation_3(\org\allbinary\math\AngleInfo::getInstance_1(\org\allbinary\math\AngleFactory::getInstance_0()->QUARTER_TOTAL_ANGLE), \org\allbinary\util\CircularIndexUtil::createInstance_1(4), (new \org\allbinary\animation\IndexedAnimationBehavior())->jinit_IndexedAnimationBehavior_2(1, 250));
        $this->initFields_NullRotationAnimation2();
        return $this;
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullRotationAnimation2(): void {
    \org\allbinary\animation\NullRotationAnimation2::jclinit();
}

