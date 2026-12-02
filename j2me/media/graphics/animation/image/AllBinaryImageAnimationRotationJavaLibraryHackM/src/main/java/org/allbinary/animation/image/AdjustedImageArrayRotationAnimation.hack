// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class AdjustedImageArrayRotationAnimation extends \org\allbinary\animation\image\ImageArrayRotationAnimation {
    public int $dx = 0;
    public int $dy = 0;
    public static bool $jci_AdjustedImageArrayRotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_AdjustedImageArrayRotationAnimation) {
            return;
        }
        self::$jci_AdjustedImageArrayRotationAnimation = true;
    }

    public function initFields_AdjustedImageArrayRotationAnimation(): this {
        return $this;
    }
    public static function createAdjustedImageArrayRotationAnimationInfo_2(dynamic $anyType, dynamic $animationBehavior): dynamic {
        $imageRotationAnimationInfo = $anyType;
        return (new \org\allbinary\animation\image\AdjustedImageArrayRotationAnimation())->jinit_AdjustedImageArrayRotationAnimation_6($imageRotationAnimationInfo->getImageArray_0(), $imageRotationAnimationInfo->getAngleInfoP_0(), $imageRotationAnimationInfo->getTotalAngle_0(), $imageRotationAnimationInfo->getDx_0(), $imageRotationAnimationInfo->getDy_0(), $animationBehavior);
    }
    public static function createAnimation_4(dynamic $imageArray, dynamic $angleInfo, int $totalAngle, dynamic $animationBehavior): dynamic {
        return (new \org\allbinary\animation\image\AdjustedImageArrayRotationAnimation())->jinit_AdjustedImageArrayRotationAnimation_6($imageArray, $angleInfo, $totalAngle, \JR::i32(-(\JR::shr($imageArray->a[0]->getWidth_0(), 2))), \JR::i32(-(\JR::shr($imageArray->a[0]->getHeight_0(), 2))), $animationBehavior);
    }
    public function jinit_AdjustedImageArrayRotationAnimation_6(dynamic $imageArray, dynamic $angleInfo, int $totalAngle, int $dx, int $dy, dynamic $animationBehavior): this {
        $this->jinit_ImageArrayRotationAnimation_4($imageArray, $angleInfo, $totalAngle, $animationBehavior);
        $this->initFields_AdjustedImageArrayRotationAnimation();
        $this->init_2($dx, $dy);
        return $this;
    }
    public function init_2(int $dx, int $dy): void {
        $this->setDx_1($dx);
        $this->setDy_1($dy);
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        parent::paintXY_3($graphics, \JR::i32($x + $this->dx), \JR::i32($y + $this->dy));
    }
    public function setDx_1(int $dx): void {
        $this->dx = $dx;
    }
    public function getDx_0(): int {
        return $this->dx;
    }
    public function setDy_1(int $dy): void {
        $this->dy = $dy;
    }
    public function getDy_0(): int {
        return $this->dy;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdjustedImageArrayRotationAnimation(): void {
    \org\allbinary\animation\image\AdjustedImageArrayRotationAnimation::jclinit();
}

