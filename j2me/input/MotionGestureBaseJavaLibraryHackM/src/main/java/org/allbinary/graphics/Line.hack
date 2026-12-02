// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class Line extends \java\lang\Object_ {
    public dynamic $p1 = null;
    public dynamic $p2 = null;
    public num $deltaX = 0.0;
    public num $deltaY = 0.0;
    public static bool $jci_Line = false;

    public static function jclinit(): void {
        if (self::$jci_Line) {
            return;
        }
        self::$jci_Line = true;
    }

    public function initFields_Line(): this {
        return $this;
    }
    public function jinit_Line_2(dynamic $p1, dynamic $p2): this {
        $this->jinit_Object_0();
        $this->initFields_Line();
        $this->p1 = \org\allbinary\graphics\PointFactory::getInstance_0()->ZERO_ZERO;
        $this->p2 = $this->p1;
        $this->setP1_1($p1);
        $this->setP2_1($p2);
        return $this;
    }
    public function getGradient_0(): num {
        return \JR::ddiv($this->getDeltaY_0(), $this->getDeltaX_0());
    }
    public function update_0(): void {
        $this->deltaX = (((float) ($this->getP1_0()->getX_0())) - ((float) ($this->getP2_0()->getX_0())));
        $this->deltaY = (((float) ($this->getP1_0()->getY_0())) - ((float) ($this->getP2_0()->getY_0())));
    }
    public function getDeltaX_0(): num {
        return $this->deltaX;
    }
    public function getDeltaY_0(): num {
        return $this->deltaY;
    }
    public function getP1_0(): dynamic {
        return $this->p1;
    }
    public function getP2_0(): dynamic {
        return $this->p2;
    }
    public function setP1_1(dynamic $p1): void {
        $this->p1 = $p1;
        $this->update_0();
    }
    public function setP2_1(dynamic $p2): void {
        $this->p2 = $p2;
        $this->update_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_Line(): void {
    \org\allbinary\graphics\Line::jclinit();
}

