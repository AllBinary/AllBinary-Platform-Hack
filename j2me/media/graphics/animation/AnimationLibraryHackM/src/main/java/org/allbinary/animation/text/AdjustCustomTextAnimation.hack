// Generated Code Do Not Modify
namespace org\allbinary\animation\text;

class AdjustCustomTextAnimation extends \org\allbinary\animation\text\CustomTextAnimation {
    public int $dx = 0;
    public int $dy = 0;
    public static bool $jci_AdjustCustomTextAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_AdjustCustomTextAnimation) {
            return;
        }
        self::$jci_AdjustCustomTextAnimation = true;
    }

    public function initFields_AdjustCustomTextAnimation(): this {
        return $this;
    }
    public function jinit_AdjustCustomTextAnimation_5(dynamic $text, int $fontSize, int $dx, int $dy, dynamic $animationBehavior): this {
        $this->jinit_CustomTextAnimation_3($text, $fontSize, $animationBehavior);
        $this->initFields_AdjustCustomTextAnimation();
        $this->dx = $dx;
        $this->dy = $dy;
        return $this;
    }
    public function getDx_0(): int {
        return $this->dx;
    }
    public function setDx_1(int $dx): void {
        $this->dx = $dx;
    }
    public function getDy_0(): int {
        return $this->dy;
    }
    public function setDy_1(int $dy): void {
        $this->dy = $dy;
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        parent::paintXY_3($graphics, \JR::i32($x + $this->dx), \JR::i32($y + $this->dy));
    }
}

<<__DynamicallyCallable>>
function jclinit_AdjustCustomTextAnimation(): void {
    \org\allbinary\animation\text\AdjustCustomTextAnimation::jclinit();
}

