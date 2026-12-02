// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class GPoint extends \java\lang\Object_ {
    public int $x = 0;
    public int $y = 0;
    public int $z = 0;
    public static bool $jci_GPoint = false;
    public static dynamic $POINT_LABEL = 'Point: ';

    public static function jclinit(): void {
        if (self::$jci_GPoint) {
            return;
        }
        self::$jci_GPoint = true;
    }

    public function initFields_GPoint(): this {
        return $this;
    }
    public static function getInstance_1(dynamic $point): dynamic {
        return (new \org\allbinary\graphics\GPoint())->jinit_GPoint_3($point->getX_0(), $point->getY_0(), $point->getZ_0());
    }
    public function jinit_GPoint_3(int $x, int $y, int $z): this {
        $this->jinit_Object_0();
        $this->initFields_GPoint();
        $this->x = $x;
        $this->y = $y;
        $this->z = $z;
        return $this;
    }
    public function getX_0(): int {
        return $this->x;
    }
    public function getY_0(): int {
        return $this->y;
    }
    public function getZ_0(): int {
        return $this->z;
    }
    public function getRawX_0(): int {
        return $this->x;
    }
    public function getRawY_0(): int {
        return $this->y;
    }
    public function getRawZ_0(): int {
        return $this->z;
    }
    public function toString_0(): dynamic {
        return \org\allbinary\graphics\GPoint::toStringStatic_3($this->getX_0(), $this->getY_0(), $this->getZ_0());
    }
    public static function toStringStatic_3(int $x, int $y, int $z): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $positionStrings = \org\allbinary\math\PositionStrings::getInstance_0();
        $stringBuffer->append_1(self::$POINT_LABEL);
        $stringBuffer->append_1($positionStrings->X_LABEL);
        $stringBuffer->appendint_1($x);
        $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE);
        $stringBuffer->append_1($positionStrings->Y_LABEL);
        $stringBuffer->appendint_1($y);
        $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE);
        $stringBuffer->append_1($positionStrings->Z_LABEL);
        $stringBuffer->appendint_1($z);
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GPoint(): void {
    \org\allbinary\graphics\GPoint::jclinit();
}

