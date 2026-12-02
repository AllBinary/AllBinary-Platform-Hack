// Generated Code Do Not Modify
namespace org\allbinary\animation\vector;

class RectangleAdjustedAnimation extends \org\allbinary\animation\Animation implements \org\allbinary\graphics\color\ColorCompositeInterface {
    public int $width = 0;
    public int $height = 0;
    public int $offsetX = 0;
    public int $offsetY = 0;
    public static bool $jci_RectangleAdjustedAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_RectangleAdjustedAnimation) {
            return;
        }
        self::$jci_RectangleAdjustedAnimation = true;
    }

    public function initFields_RectangleAdjustedAnimation(): this {
        return $this;
    }
    public function jinit_RectangleAdjustedAnimation_5(int $width, int $height, int $offsetX, int $offsetY, dynamic $basicColor): this {
        $this->jinit_Animation_0();
        $this->initFields_RectangleAdjustedAnimation();
        $this->width = $width;
        $this->height = $height;
        $this->offsetX = $offsetX;
        $this->offsetY = $offsetY;
        $this->setBasicColorP_1($basicColor);
        return $this;
    }
    public function nextFrame_0(): void {
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->getBasicColorP_0(), $this->getColor_0());
        $graphics->drawRect_4(\JR::i32($x + $this->offsetX), \JR::i32($y + $this->offsetY), $this->width, $this->height);
    }
    public function setWidth_1(int $width): void {
        $this->width = $width;
    }
    public function setHeight_1(int $height): void {
        $this->height = $height;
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
function jclinit_RectangleAdjustedAnimation(): void {
    \org\allbinary\animation\vector\RectangleAdjustedAnimation::jclinit();
}

