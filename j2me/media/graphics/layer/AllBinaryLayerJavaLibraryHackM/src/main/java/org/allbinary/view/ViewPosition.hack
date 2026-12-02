// Generated Code Do Not Modify
namespace org\allbinary\view;

class ViewPosition extends \org\allbinary\view\ViewPositionBase {
    public dynamic $allbinaryLayer = null;
    public static bool $jci_ViewPosition = false;

    public static function jclinit(): void {
        if (self::$jci_ViewPosition) {
            return;
        }
        self::$jci_ViewPosition = true;
    }

    public function initFields_ViewPosition(): this {
        $this->allbinaryLayer = \org\allbinary\layer\AllBinaryLayer::$NULL_ALLBINARY_LAYER;
        return $this;
    }
    public static function getInstanceD_0(): dynamic {
        return (new \org\allbinary\view\ViewPosition())->jinit_ViewPosition_3(0, 0, 0);
    }
    public function jinit_ViewPosition_3(int $x, int $y, int $z): this {
        $this->jinit_ViewPositionBase_3($x, $y, $z);
        $this->initFields_ViewPosition();
        return $this;
    }
    public function getX_0(): int {
        return $this->allbinaryLayer->getXP_0();
    }
    public function getY_0(): int {
        return $this->allbinaryLayer->getYP_0();
    }
    public function getZ_0(): int {
        return $this->allbinaryLayer->getZP_0();
    }
    public function getX2_0(): int {
        return \JR::i32($this->getX_0() + $this->allbinaryLayer->getWidth_0());
    }
    public function getY2_0(): int {
        return \JR::i32($this->getY_0() + $this->allbinaryLayer->getHeight_0());
    }
    public function getZ2_0(): int {
        return \JR::i32((\JR::ladd($this->getZ_0(), $this->allbinaryLayer->getDepth_0())));
    }
    public function setAllbinaryLayer_1(dynamic $allbinaryLayer): void {
        $this->allbinaryLayer = $allbinaryLayer;
    }
}

<<__DynamicallyCallable>>
function jclinit_ViewPosition(): void {
    \org\allbinary\view\ViewPosition::jclinit();
}

