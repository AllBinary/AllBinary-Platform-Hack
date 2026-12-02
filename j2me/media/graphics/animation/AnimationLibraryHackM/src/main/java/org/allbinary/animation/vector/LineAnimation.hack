// Generated Code Do Not Modify
namespace org\allbinary\animation\vector;

class LineAnimation extends \org\allbinary\animation\Animation implements \org\allbinary\graphics\color\ColorCompositeInterface, \org\allbinary\layer\PositionInterface {
    public dynamic $newLine = null;
    public dynamic $tempLine = null;
    public dynamic $line = null;
    public static bool $jci_LineAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_LineAnimation) {
            return;
        }
        self::$jci_LineAnimation = true;
    }

    public function initFields_LineAnimation(): this {
        $this->newLine = \JR::newArray2(2, 2, 0);
        $this->tempLine = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY_ARRAY;
        $this->line = \JR::newArray2(2, 2, 0);
        return $this;
    }
    public function jinit_LineAnimation_1(dynamic $basicColor): this {
        $this->jinit_Animation_0();
        $this->initFields_LineAnimation();
        $this->setBasicColorP_1($basicColor);
        return $this;
    }
    public function init_2(int $x, int $y): void {
        $this->newLine->a[0]->a[0] = $x;
        $this->newLine->a[0]->a[1] = $y;
        $this->newLine->a[1]->a[0] = $x;
        $this->newLine->a[1]->a[1] = $y;
        $this->tempLine = $this->line;
        $this->line = $this->newLine;
        $this->newLine = $this->tempLine;
    }
    public function setPosition_3(int $x, int $y, int $z): void {
        $this->newLine->a[0]->a[0] = $this->line->a[1]->a[0];
        $this->newLine->a[0]->a[1] = $this->line->a[1]->a[1];
        $this->newLine->a[1]->a[0] = $x;
        $this->newLine->a[1]->a[1] = $y;
        $this->tempLine = $this->line;
        $this->line = $this->newLine;
        $this->newLine = $this->tempLine;
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $currentLine = $this->line;
        $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->getBasicColorP_0(), $this->getColor_0());
        $graphics->drawLine_4($currentLine->a[0]->a[0], $currentLine->a[0]->a[1], $currentLine->a[1]->a[0], $currentLine->a[1]->a[1]);
    }
    public function nextFrame_0(): void {
    }
    public function getBasicColorP_0(): dynamic {
        return parent::getBasicColorP_0();
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        parent::setBasicColorP_1($basicColor);
    }
}

<<__DynamicallyCallable>>
function jclinit_LineAnimation(): void {
    \org\allbinary\animation\vector\LineAnimation::jclinit();
}

