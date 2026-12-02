// Generated Code Do Not Modify
namespace org\allbinary\animation;

class FillAnimation extends \org\allbinary\animation\IndexedAnimation {
    public dynamic $pixelBuffer = null;
    public int $width = 0;
    public int $height = 0;
    public static bool $jci_FillAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_FillAnimation) {
            return;
        }
        self::$jci_FillAnimation = true;
    }

    public function initFields_FillAnimation(): this {
        return $this;
    }
    public function jinit_FillAnimation_4(dynamic $pixelBuffer, int $width, int $height, dynamic $animationBehavior): this {
        $this->jinit_IndexedAnimation_1($animationBehavior);
        $this->initFields_FillAnimation();
        $this->width = 100;
        $this->height = 100;
        $this->pixelBuffer = $pixelBuffer;
        return $this;
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $changed = false;
        if ((($this->getBasicColorP_0() === null) || (\JV::intValue_0($this->getBasicColorP_0()) != $basicColor->intValue_0()))) {
            $changed = true;
        }
        parent::setBasicColorP_1($basicColor);
        if ($changed) {
            $this->updateModifiers_0();
        }
    }
    public function changeBasicColor_1(dynamic $basicColor): void {
        $changed = false;
        if ((($this->getChangeBasicColor_0() === null) || (\JV::intValue_0($this->getChangeBasicColor_0()) != $basicColor->intValue_0()))) {
            $changed = true;
        }
        parent::changeBasicColor_1($basicColor);
        if ($changed) {
            $this->updateModifiers_0();
        }
    }
    public function setAlpha_1(int $alpha): void {
        $changed = false;
        if (($this->alphaP != $alpha)) {
            $changed = true;
        }
        parent::setAlpha_1($alpha);
        if ($changed) {
            $this->updateModifiers_0();
        }
    }
    public function setScale_2(num $scaleX, num $scaleY): void {
    }
    public function setMaxScale_2(num $maxScaleX, num $maxScaleY): void {
    }
    public function updateModifiers_0(): void {
    }
    public function paint_1(dynamic $g): void {
        $g->drawRGB_8($this->pixelBuffer, 0, $this->width, 0, 0, $this->width, $this->height, true);
    }
}

<<__DynamicallyCallable>>
function jclinit_FillAnimation(): void {
    \org\allbinary\animation\FillAnimation::jclinit();
}

