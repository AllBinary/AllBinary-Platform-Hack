// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class LinePathRelativeAnimation extends \org\allbinary\game\layer\LinePathAnimation {
    public static bool $jci_LinePathRelativeAnimation = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_LinePathRelativeAnimation) {
            return;
        }
        self::$jci_LinePathRelativeAnimation = true;
        self::$instanceC = (new \org\allbinary\game\layer\LinePathRelativeAnimation())->jinit_LinePathRelativeAnimation_0();
    }

    public function initFields_LinePathRelativeAnimation(): this {
        return $this;
    }

    public function jinit_LinePathRelativeAnimation_0(): this {
        $this->jinit_LinePathAnimation_0();
        $this->initFields_LinePathRelativeAnimation();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function paint_4(dynamic $graphics, dynamic $point, dynamic $nextPoint, dynamic $tiledLayer): void {
        $graphics->drawLine_4(\JR::i32($nextPoint->getX_0() - $tiledLayer->getXP_0()), \JR::i32($nextPoint->getY_0() - $tiledLayer->getYP_0()), \JR::i32($point->getX_0() - $tiledLayer->getXP_0()), \JR::i32($point->getY_0() - $tiledLayer->getYP_0()));
    }
}

<<__DynamicallyCallable>>
function jclinit_LinePathRelativeAnimation(): void {
    \org\allbinary\game\layer\LinePathRelativeAnimation::jclinit();
}

