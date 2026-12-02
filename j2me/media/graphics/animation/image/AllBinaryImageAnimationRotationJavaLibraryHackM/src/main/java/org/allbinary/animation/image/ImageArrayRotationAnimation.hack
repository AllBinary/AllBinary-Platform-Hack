// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ImageArrayRotationAnimation extends \org\allbinary\animation\image\ImageArrayBaseRotationAnimation {
    public int $expectedTotalFrames = 0;
    public static bool $jci_ImageArrayRotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_ImageArrayRotationAnimation) {
            return;
        }
        self::$jci_ImageArrayRotationAnimation = true;
    }

    public function initFields_ImageArrayRotationAnimation(): this {
        return $this;
    }
    public static function createAnimation_2(dynamic $anyType, dynamic $animationBehavior): dynamic {
        $imageRotationAnimationInfo = $anyType;
        return (new \org\allbinary\animation\image\ImageArrayRotationAnimation())->jinit_ImageArrayRotationAnimation_4($imageRotationAnimationInfo->getImageArray_0(), $imageRotationAnimationInfo->getAngleInfoP_0(), $imageRotationAnimationInfo->getTotalAngle_0(), $animationBehavior);
    }
    public function jinit_ImageArrayRotationAnimation_4(dynamic $imageArray, dynamic $angleInfo, int $totalAngle, dynamic $animationBehavior): this {
        $this->jinit_ImageArrayBaseRotationAnimation_3($imageArray, $angleInfo, $animationBehavior);
        $this->initFields_ImageArrayRotationAnimation();
        $this->initImageArray_3($imageArray, $angleInfo, $totalAngle);
        return $this;
    }
    public function initImageArray_3(dynamic $imageArray, dynamic $angleInfo, int $totalAngle): void {
        $this->expectedTotalFrames = \JR::idiv($totalAngle, $this->angleInfo->getAngleIncrementInfo_0()->getAngleIncrement_0());
        $this->angleInfo->adjustAngle_1(0);
        if (($this->expectedTotalFrames != $this->getSize_0())) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Wrong Number of Frames'));
        }
    }
    public function setImageArray_1(dynamic $imageArray): void {
        parent::setImageArray_1($imageArray);
        $this->angleInfo->adjustAngle_1(0);
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageArrayRotationAnimation(): void {
    \org\allbinary\animation\image\ImageArrayRotationAnimation::jclinit();
}

