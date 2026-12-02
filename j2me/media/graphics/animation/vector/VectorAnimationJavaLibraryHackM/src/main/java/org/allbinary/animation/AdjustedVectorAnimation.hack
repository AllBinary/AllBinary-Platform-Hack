// Generated Code Do Not Modify
namespace org\allbinary\animation;

class AdjustedVectorAnimation extends \org\allbinary\animation\VectorAnimation {
    public int $dx = 0;
    public int $dy = 0;
    public static bool $jci_AdjustedVectorAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_AdjustedVectorAnimation) {
            return;
        }
        self::$jci_AdjustedVectorAnimation = true;
    }

    public function initFields_AdjustedVectorAnimation(): this {
        return $this;
    }
    public function jinit_AdjustedVectorAnimation_5(dynamic $currentPoints, dynamic $basicColor, int $dx, int $dy, dynamic $animationBehavior): this {
        $this->jinit_VectorAnimation_3($currentPoints, $basicColor, $animationBehavior);
        $this->initFields_AdjustedVectorAnimation();
        $this->dx = $dx;
        $this->dy = $dy;
        return $this;
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        parent::paintXY_3($graphics, \JR::i32($x + $this->dx), \JR::i32($y + $this->dy));
    }
}

<<__DynamicallyCallable>>
function jclinit_AdjustedVectorAnimation(): void {
    \org\allbinary\animation\AdjustedVectorAnimation::jclinit();
}

