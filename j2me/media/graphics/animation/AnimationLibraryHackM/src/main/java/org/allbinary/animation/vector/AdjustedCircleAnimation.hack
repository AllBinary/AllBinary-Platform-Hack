// Generated Code Do Not Modify
namespace org\allbinary\animation\vector;

class AdjustedCircleAnimation extends \org\allbinary\animation\vector\CircleAnimation {
    public int $xAdjustment = 0;
    public int $yAdjustment = 0;
    public static bool $jci_AdjustedCircleAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_AdjustedCircleAnimation) {
            return;
        }
        self::$jci_AdjustedCircleAnimation = true;
    }

    public function initFields_AdjustedCircleAnimation(): this {
        return $this;
    }
    public static function createAnimation_5(int $width, int $height, int $xAdjustment, int $yAdjustment, dynamic $basicColor): dynamic {
        $adjustedCircleAnimation = (new \org\allbinary\animation\vector\AdjustedCircleAnimation())->jinit_AdjustedCircleAnimation_3($width, $height, $basicColor);
        $adjustedCircleAnimation->initXY_2($xAdjustment, $yAdjustment);
        return $adjustedCircleAnimation;
    }
    public static function createW_4(int $width, int $height, int $innerWidth, dynamic $basicColor): dynamic {
        $adjustedCircleAnimation = (new \org\allbinary\animation\vector\AdjustedCircleAnimation())->jinit_AdjustedCircleAnimation_3($width, $height, $basicColor);
        $adjustedCircleAnimation->init_1($innerWidth);
        return $adjustedCircleAnimation;
    }
    public function jinit_AdjustedCircleAnimation_3(int $width, int $height, dynamic $basicColor): this {
        $this->jinit_CircleAnimation_3($width, $height, $basicColor);
        $this->initFields_AdjustedCircleAnimation();
        return $this;
    }
    public function initXY_2(int $xAdjustment, int $yAdjustment): void {
        $this->xAdjustment = $xAdjustment;
        $this->yAdjustment = $yAdjustment;
    }
    public function init_1(int $innerWidth): void {
        if (\org\allbinary\AndroidUtil::isAndroid_0()) {
            $widthPortion = (\JR::idiv((\JR::i32((\JR::idiv($innerWidth, 3)) * 10)), 7));
            $this->xAdjustment = (-(\JR::arith('MINUS', (\JR::shr($this->width, 1)), $widthPortion)));
            $this->yAdjustment = $this->xAdjustment;
        } else {
            $this->xAdjustment = (-(\JR::arith('MINUS', (\JR::shr($this->width, 1)), $innerWidth)));
            $this->yAdjustment = $this->xAdjustment;
        }
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->getBasicColorP_0(), $this->getColor_0());
        $graphics->drawArc_6(\JR::i32($x + $this->xAdjustment), \JR::i32($y + $this->yAdjustment), $this->width, $this->height, 0, $this->TOTAL_ANGLE);
    }
}

<<__DynamicallyCallable>>
function jclinit_AdjustedCircleAnimation(): void {
    \org\allbinary\animation\vector\AdjustedCircleAnimation::jclinit();
}

