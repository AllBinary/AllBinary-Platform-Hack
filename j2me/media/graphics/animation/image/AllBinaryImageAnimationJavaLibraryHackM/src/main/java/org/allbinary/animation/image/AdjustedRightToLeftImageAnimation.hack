// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class AdjustedRightToLeftImageAnimation extends \org\allbinary\animation\image\RightToLeftImageAnimation {
    public int $dx = 0;
    public int $dy = 0;
    public static bool $jci_AdjustedRightToLeftImageAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_AdjustedRightToLeftImageAnimation) {
            return;
        }
        self::$jci_AdjustedRightToLeftImageAnimation = true;
    }

    public function initFields_AdjustedRightToLeftImageAnimation(): this {
        return $this;
    }
    public function jinit_AdjustedRightToLeftImageAnimation_4(dynamic $image, int $dx, int $dy, dynamic $animationBehavior): this {
        $this->jinit_RightToLeftImageAnimation_2($image, $animationBehavior);
        $this->initFields_AdjustedRightToLeftImageAnimation();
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
function jclinit_AdjustedRightToLeftImageAnimation(): void {
    \org\allbinary\animation\image\AdjustedRightToLeftImageAnimation::jclinit();
}

