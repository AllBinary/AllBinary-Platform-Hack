// Generated Code Do Not Modify
namespace org\allbinary\animation\vector;

class RectangleFilledAdjustedAnimation extends \org\allbinary\animation\vector\RectangleFilledAnimation implements \org\allbinary\graphics\color\ColorCompositeInterface {
    public int $offsetX = 0;
    public int $offsetY = 0;
    public static bool $jci_RectangleFilledAdjustedAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_RectangleFilledAdjustedAnimation) {
            return;
        }
        self::$jci_RectangleFilledAdjustedAnimation = true;
    }

    public function initFields_RectangleFilledAdjustedAnimation(): this {
        return $this;
    }
    public function jinit_RectangleFilledAdjustedAnimation_5(int $width, int $height, int $offsetX, int $offsetY, dynamic $basicColor): this {
        $this->jinit_RectangleFilledAnimation_3($width, $height, $basicColor);
        $this->initFields_RectangleFilledAdjustedAnimation();
        $this->offsetX = $offsetX;
        $this->offsetY = $offsetY;
        $this->setBasicColorP_1($basicColor);
        return $this;
    }
    public function nextFrame_0(): void {
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->getBasicColorP_0(), $this->getColor_0());
        parent::paintXY_3($graphics, \JR::i32($x + $this->offsetX), \JR::i32($y + $this->offsetY));
    }
    public function setOffsetX_1(int $offsetX): void {
        $this->offsetX = $offsetX;
    }
    public function setOffsetY_1(int $offsetY): void {
        $this->offsetY = $offsetY;
    }
    public function getBasicColorP_0(): dynamic {
        return parent::getBasicColorP_0();
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        parent::setBasicColorP_1($basicColor);
    }
}

<<__DynamicallyCallable>>
function jclinit_RectangleFilledAdjustedAnimation(): void {
    \org\allbinary\animation\vector\RectangleFilledAdjustedAnimation::jclinit();
}

