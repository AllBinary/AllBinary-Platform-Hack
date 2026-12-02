// Generated Code Do Not Modify
namespace org\allbinary\animation;

class RotationAnimation extends \org\allbinary\animation\IndexedAnimation implements \org\allbinary\animation\RotationAnimationInterface {
    public dynamic $frameUtil = null;
    public dynamic $directionUtil = null;
    public dynamic $angleInfo = null;
    public dynamic $circularIndexUtil = null;
    public static bool $jci_RotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_RotationAnimation) {
            return;
        }
        self::$jci_RotationAnimation = true;
    }

    public function initFields_RotationAnimation(): this {
        $this->frameUtil = \org\allbinary\math\FrameUtil::getInstance_0();
        $this->directionUtil = \org\allbinary\direction\DirectionUtil::getInstance_0();
        return $this;
    }
    public function jinit_RotationAnimation_3(dynamic $angleInfo, dynamic $circularIndexUtil, dynamic $animationBehavior): this {
        $this->jinit_IndexedAnimation_1($animationBehavior);
        $this->initFields_RotationAnimation();
        $this->angleInfo = $angleInfo;
        $this->circularIndexUtil = $circularIndexUtil;
        return $this;
    }
    public function nextRotationX_0(): void {
    }
    public function previousRotationX_0(): void {
    }
    public function nextRotation_0(): void {
        $this->angleInfo->adjustAngle_1($this->circularIndexUtil->next_0());
    }
    public function previousRotation_0(): void {
        $this->angleInfo->adjustAngle_1($this->circularIndexUtil->previous_0());
    }
    public function nextRotationZ_0(): void {
    }
    public function previousRotationZ_0(): void {
    }
    public function setFrame_1(int $index): void {
        $this->circularIndexUtil->setIndex_1($index);
        $newFrame = $this->circularIndexUtil->getIndex_0();
        $this->angleInfo->adjustAngle_1($newFrame);
    }
    public function setFrameByDirection_1(dynamic $direction): void {
        $angle = $this->directionUtil->getFrameAngle_1($direction);
        $this->adjustFrameToAngle_1($angle);
    }
    public function setFrameToAngle_1(dynamic $angle): void {
        $this->adjustFrameToAngle_1($angle);
    }
    public function adjustFrameToAngle_1(dynamic $angle): void {
        $this->adjustFrame_1($angle->getValue_0());
    }
    public function adjustFrame_1(int $angle): void {
        $this->setFrame_1($this->frameUtil->getFrameForAngle_2($angle, $this->angleInfo->getAngleIncrementInfo_0()->getAngleIncrement_0()));
    }
    public function getFrame_0(): int {
        return $this->circularIndexUtil->getIndex_0();
    }
    public function getSize_0(): int {
        return $this->circularIndexUtil->getSize_0();
    }
    public function getAngleInfoP_0(): dynamic {
        return $this->angleInfo;
    }
    public function toString_0(): dynamic {
        return (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(parent::toString_0())->append_1('circularIndexUtil: ')->append_1($this->circularIndexUtil->toString_0())->append_1('angleInfo: ')->append_1($this->angleInfo->toString_0())->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_RotationAnimation(): void {
    \org\allbinary\animation\RotationAnimation::jclinit();
}

