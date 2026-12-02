// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class AllBinaryAdjustedAndroidImageRotationAnimation extends \org\allbinary\animation\image\AllBinaryFlickerAndroidImageRotationAnimation {
    public int $dx = 0;
    public int $dy = 0;
    public static bool $jci_AllBinaryAdjustedAndroidImageRotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryAdjustedAndroidImageRotationAnimation) {
            return;
        }
        self::$jci_AllBinaryAdjustedAndroidImageRotationAnimation = true;
    }

    public function initFields_AllBinaryAdjustedAndroidImageRotationAnimation(): this {
        return $this;
    }
    public function jinit_AllBinaryAdjustedAndroidImageRotationAnimation_7(dynamic $originalImage, dynamic $image, dynamic $angleInfo, int $totalAngle, int $dx, int $dy, dynamic $animationBehavior): this {
        $this->jinit_AllBinaryFlickerAndroidImageRotationAnimation_5($originalImage, $image, $angleInfo, $totalAngle, $animationBehavior);
        $this->initFields_AllBinaryAdjustedAndroidImageRotationAnimation();
        $this->init_2($dx, $dy);
        return $this;
    }
    public function init_2(int $dx, int $dy): void {
        $this->dx = $dx;
        $this->dy = $dy;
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
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        parent::paintXY_3($graphics, \JR::i32($x + $this->dx), \JR::i32($y + $this->dy));
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryAdjustedAndroidImageRotationAnimation(): void {
    \org\allbinary\animation\image\AllBinaryAdjustedAndroidImageRotationAnimation::jclinit();
}

