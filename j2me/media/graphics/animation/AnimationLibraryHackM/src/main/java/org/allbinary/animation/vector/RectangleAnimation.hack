// Generated Code Do Not Modify
namespace org\allbinary\animation\vector;

class RectangleAnimation extends \org\allbinary\animation\Animation implements \org\allbinary\graphics\color\ColorCompositeInterface {
    public int $width = 0;
    public int $height = 0;
    public static bool $jci_RectangleAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_RectangleAnimation) {
            return;
        }
        self::$jci_RectangleAnimation = true;
    }

    public function initFields_RectangleAnimation(): this {
        return $this;
    }
    public function jinit_RectangleAnimation_3(int $width, int $height, dynamic $basicColor): this {
        $this->jinit_Animation_0();
        $this->initFields_RectangleAnimation();
        $this->width = $width;
        $this->height = $height;
        $this->setBasicColorP_1($basicColor);
        return $this;
    }
    public function nextFrame_0(): void {
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->getBasicColorP_0(), $this->getColor_0());
        $graphics->drawRect_4($x, $y, $this->width, $this->height);
    }
    public function setWidth_1(int $width): void {
        $this->width = $width;
    }
    public function setHeight_1(int $height): void {
        $this->height = $height;
    }
    public function getBasicColorP_0(): dynamic {
        return parent::getBasicColorP_0();
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        parent::setBasicColorP_1($basicColor);
    }
}

<<__DynamicallyCallable>>
function jclinit_RectangleAnimation(): void {
    \org\allbinary\animation\vector\RectangleAnimation::jclinit();
}

