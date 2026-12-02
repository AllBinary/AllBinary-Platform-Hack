// Generated Code Do Not Modify
namespace org\allbinary\animation\vector;

class CircleAnimation extends \org\allbinary\animation\Animation implements \org\allbinary\graphics\color\ColorCompositeInterface {
    public int $TOTAL_ANGLE = 0;
    public int $width = 0;
    public int $height = 0;
    public static bool $jci_CircleAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_CircleAnimation) {
            return;
        }
        self::$jci_CircleAnimation = true;
    }

    public function initFields_CircleAnimation(): this {
        $this->TOTAL_ANGLE = \JR::d2i(\org\allbinary\math\AngleFactory::getInstance_0()->TOTAL_ANGLE);
        return $this;
    }
    public function jinit_CircleAnimation_3(int $width, int $height, dynamic $basicColor): this {
        $this->jinit_Animation_0();
        $this->initFields_CircleAnimation();
        $this->width = $width;
        $this->height = $height;
        $this->setBasicColorP_1($basicColor);
        return $this;
    }
    public function nextFrame_0(): void {
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->getBasicColorP_0(), $this->getColor_0());
        $graphics->drawArc_6($x, $y, $this->width, $this->height, 0, $this->TOTAL_ANGLE);
    }
    public function getBasicColorP_0(): dynamic {
        return parent::getBasicColorP_0();
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        parent::setBasicColorP_1($basicColor);
    }
}

<<__DynamicallyCallable>>
function jclinit_CircleAnimation(): void {
    \org\allbinary\animation\vector\CircleAnimation::jclinit();
}

