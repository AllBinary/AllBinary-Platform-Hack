// Generated Code Do Not Modify
namespace org\allbinary\animation\vector;

class CircleFilledAnimation extends \org\allbinary\animation\Animation implements \org\allbinary\graphics\color\ColorCompositeInterface {
    public int $width = 0;
    public int $height = 0;
    public static bool $jci_CircleFilledAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_CircleFilledAnimation) {
            return;
        }
        self::$jci_CircleFilledAnimation = true;
    }

    public function initFields_CircleFilledAnimation(): this {
        return $this;
    }
    public function jinit_CircleFilledAnimation_3(int $width, int $height, dynamic $basicColor): this {
        $this->jinit_Animation_0();
        $this->initFields_CircleFilledAnimation();
        $this->width = $width;
        $this->height = $height;
        $this->setBasicColorP_1($basicColor);
        return $this;
    }
    public function nextFrame_0(): void {
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->getBasicColorP_0(), $this->getColor_0());
        $graphics->fillRect_4($x, $y, $this->width, $this->height);
    }
    public function getBasicColorP_0(): dynamic {
        return parent::getBasicColorP_0();
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        parent::setBasicColorP_1($basicColor);
    }
}

<<__DynamicallyCallable>>
function jclinit_CircleFilledAnimation(): void {
    \org\allbinary\animation\vector\CircleFilledAnimation::jclinit();
}

