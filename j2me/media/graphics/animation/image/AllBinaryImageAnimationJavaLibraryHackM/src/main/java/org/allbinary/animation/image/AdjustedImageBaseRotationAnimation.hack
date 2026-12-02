// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class AdjustedImageBaseRotationAnimation extends \org\allbinary\animation\image\ImageBaseRotationAnimation {
    public int $dx = 0;
    public int $dy = 0;
    public static bool $jci_AdjustedImageBaseRotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_AdjustedImageBaseRotationAnimation) {
            return;
        }
        self::$jci_AdjustedImageBaseRotationAnimation = true;
    }

    public function initFields_AdjustedImageBaseRotationAnimation(): this {
        return $this;
    }
    public function jinit_AdjustedImageBaseRotationAnimation_6(dynamic $image, dynamic $angleInfo, int $totalAngle, int $dx, int $dy, dynamic $animationBehavior): this {
        $this->jinit_ImageBaseRotationAnimation_4($image, $angleInfo, $totalAngle, $animationBehavior);
        $this->initFields_AdjustedImageBaseRotationAnimation();
        $this->init_2($dx, $dy);
        return $this;
    }
    public function init_2(int $dx, int $dy): void {
        $this->dx = $dx;
        $this->dy = $dy;
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        parent::paintXY_3($graphics, \JR::i32($x + $this->dx), \JR::i32($y + $this->dy));
    }
}

<<__DynamicallyCallable>>
function jclinit_AdjustedImageBaseRotationAnimation(): void {
    \org\allbinary\animation\image\AdjustedImageBaseRotationAnimation::jclinit();
}

