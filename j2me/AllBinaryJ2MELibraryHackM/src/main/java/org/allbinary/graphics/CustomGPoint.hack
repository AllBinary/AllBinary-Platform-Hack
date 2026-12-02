// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class CustomGPoint extends \org\allbinary\graphics\GPoint {
    public int $cx = 0;
    public int $cy = 0;
    public int $cz = 0;
    public static bool $jci_CustomGPoint = false;
    public static dynamic $NULL_CUSTOM_POINT = null;

    public static function jclinit(): void {
        if (self::$jci_CustomGPoint) {
            return;
        }
        self::$jci_CustomGPoint = true;
        self::$NULL_CUSTOM_POINT = (new \org\allbinary\graphics\CustomGPoint())->jinit_CustomGPoint_3(0, 0, 0);
    }

    public function initFields_CustomGPoint(): this {
        return $this;
    }
    public static function getInstance_1(dynamic $point): dynamic {
        return (new \org\allbinary\graphics\CustomGPoint())->jinit_CustomGPoint_3($point->getX_0(), $point->getY_0(), $point->getZ_0());
    }
    public static function getInstance3_2(int $x, int $y): dynamic {
        return (new \org\allbinary\graphics\CustomGPoint())->jinit_CustomGPoint_3($x, $y, 3);
    }
    public function jinit_CustomGPoint_3(int $x, int $y, int $z): this {
        $this->jinit_GPoint_3($x, $y, $z);
        $this->initFields_CustomGPoint();
        return $this;
    }
    public function setX_1(int $x): void {
        $this->cx = $x;
    }
    public function getX_0(): int {
        return $this->cx;
    }
    public function setY_1(int $y): void {
        $this->cy = $y;
    }
    public function getY_0(): int {
        return $this->cy;
    }
    public function setZ_1(int $z): void {
        $this->cz = $z;
    }
    public function getZ_0(): int {
        return $this->cz;
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomGPoint(): void {
    \org\allbinary\graphics\CustomGPoint::jclinit();
}

