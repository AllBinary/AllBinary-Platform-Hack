// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class AdjustedLeftToRightImageAnimation extends \org\allbinary\animation\image\LeftToRightImageAnimation {
    public int $dx = 0;
    public int $dy = 0;
    public static bool $jci_AdjustedLeftToRightImageAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_AdjustedLeftToRightImageAnimation) {
            return;
        }
        self::$jci_AdjustedLeftToRightImageAnimation = true;
    }

    public function initFields_AdjustedLeftToRightImageAnimation(): this {
        return $this;
    }
    public function jinit_AdjustedLeftToRightImageAnimation_5(dynamic $image, dynamic $sequenceArray, int $dx, int $dy, dynamic $animationBehavior): this {
        $this->jinit_LeftToRightImageAnimation_3($image, $sequenceArray, $animationBehavior);
        $this->initFields_AdjustedLeftToRightImageAnimation();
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
function jclinit_AdjustedLeftToRightImageAnimation(): void {
    \org\allbinary\animation\image\AdjustedLeftToRightImageAnimation::jclinit();
}

