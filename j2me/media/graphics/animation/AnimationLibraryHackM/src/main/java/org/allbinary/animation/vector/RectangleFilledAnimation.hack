// Generated Code Do Not Modify
namespace org\allbinary\animation\vector;

class RectangleFilledAnimation extends \org\allbinary\animation\Animation implements \org\allbinary\graphics\color\ColorCompositeInterface {
    public int $widthP = 0;
    public int $heightP = 0;
    public static bool $jci_RectangleFilledAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_RectangleFilledAnimation) {
            return;
        }
        self::$jci_RectangleFilledAnimation = true;
    }

    public function initFields_RectangleFilledAnimation(): this {
        return $this;
    }
    public function jinit_RectangleFilledAnimation_3(int $width, int $height, dynamic $basicColor): this {
        $this->jinit_Animation_0();
        $this->initFields_RectangleFilledAnimation();
        $this->widthP = $width;
        $this->heightP = $height;
        $this->setBasicColorP_1($basicColor);
        return $this;
    }
    public function nextFrame_0(): void {
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->getBasicColorP_0(), $this->getColor_0());
        $graphics->fillRect_4($x, $y, $this->widthP, $this->heightP);
    }
    public function setWidth_1(int $width): void {
        $this->widthP = $width;
    }
    public function setHeight_1(int $height): void {
        $this->heightP = $height;
    }
    public function getBasicColorP_0(): dynamic {
        return parent::getBasicColorP_0();
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        parent::setBasicColorP_1($basicColor);
    }
}

<<__DynamicallyCallable>>
function jclinit_RectangleFilledAnimation(): void {
    \org\allbinary\animation\vector\RectangleFilledAnimation::jclinit();
}

