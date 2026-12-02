// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class AdjustedImageAnimation extends \org\allbinary\animation\image\ImageAnimation {
    public int $dx = 0;
    public int $dy = 0;
    public static bool $jci_AdjustedImageAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_AdjustedImageAnimation) {
            return;
        }
        self::$jci_AdjustedImageAnimation = true;
    }

    public function initFields_AdjustedImageAnimation(): this {
        return $this;
    }
    public function jinit_AdjustedImageAnimation_4(dynamic $image, int $dx, int $dy, dynamic $animationBehavior): this {
        $this->jinit_ImageAnimation_2($image, $animationBehavior);
        $this->initFields_AdjustedImageAnimation();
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
function jclinit_AdjustedImageAnimation(): void {
    \org\allbinary\animation\image\AdjustedImageAnimation::jclinit();
}

