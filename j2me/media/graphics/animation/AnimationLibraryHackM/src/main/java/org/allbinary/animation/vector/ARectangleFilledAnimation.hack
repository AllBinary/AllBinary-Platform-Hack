// Generated Code Do Not Modify
namespace org\allbinary\animation\vector;

class ARectangleFilledAnimation extends \org\allbinary\animation\vector\RectangleFilledAnimation {
    public int $x = 0;
    public int $y = 0;
    public static bool $jci_ARectangleFilledAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_ARectangleFilledAnimation) {
            return;
        }
        self::$jci_ARectangleFilledAnimation = true;
    }

    public function initFields_ARectangleFilledAnimation(): this {
        return $this;
    }
    public function jinit_ARectangleFilledAnimation_0(): this {
        $this->jinit_RectangleFilledAnimation_3(0, 0, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLACK);
        $this->initFields_ARectangleFilledAnimation();
        return $this;
    }
    public function nextFrame_0(): void {
    }
    public function paintXY_3(dynamic $graphics, int $unusedX, int $unusedY): void {
        parent::paintXY_3($graphics, $this->x, $this->y);
    }
}

<<__DynamicallyCallable>>
function jclinit_ARectangleFilledAnimation(): void {
    \org\allbinary\animation\vector\ARectangleFilledAnimation::jclinit();
}

