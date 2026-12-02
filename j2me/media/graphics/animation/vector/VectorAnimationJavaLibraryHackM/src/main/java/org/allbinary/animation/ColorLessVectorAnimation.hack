// Generated Code Do Not Modify
namespace org\allbinary\animation;

class ColorLessVectorAnimation extends \org\allbinary\animation\VectorAnimation {
    public static bool $jci_ColorLessVectorAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_ColorLessVectorAnimation) {
            return;
        }
        self::$jci_ColorLessVectorAnimation = true;
    }

    public function initFields_ColorLessVectorAnimation(): this {
        return $this;
    }
    public function jinit_ColorLessVectorAnimation_2(dynamic $currentPoints, dynamic $animationBehavior): this {
        $this->jinit_VectorAnimation_3($currentPoints, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE, $animationBehavior);
        $this->initFields_ColorLessVectorAnimation();
        return $this;
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->paintVectors_3($graphics, $x, $y);
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorLessVectorAnimation(): void {
    \org\allbinary\animation\ColorLessVectorAnimation::jclinit();
}

