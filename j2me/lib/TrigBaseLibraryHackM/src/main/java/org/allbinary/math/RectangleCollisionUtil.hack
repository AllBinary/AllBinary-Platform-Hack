// Generated Code Do Not Modify
namespace org\allbinary\math;

class RectangleCollisionUtil extends \java\lang\Object_ {
    public static bool $jci_RectangleCollisionUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RectangleCollisionUtil) {
            return;
        }
        self::$jci_RectangleCollisionUtil = true;
        self::$instance = (new \org\allbinary\math\RectangleCollisionUtil())->jinit_RectangleCollisionUtil_0();
    }

    public function initFields_RectangleCollisionUtil(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_RectangleCollisionUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RectangleCollisionUtil();
        return $this;
    }
    public function isCollision_8(int $rectX1, int $rectY1, int $rectX2, int $rectY2, int $rect2X1, int $rect2Y1, int $rect2X2, int $rect2Y2): bool {
        if ((((($rect2X1 >= $rectX2) || ($rect2Y1 >= $rectY2)) || ($rect2X2 <= $rectX1)) || ($rect2Y2 <= $rectY1))) {
            return false;
        } else {
            return true;
        }
    }
    public function isInside_6(int $rectX1, int $rectY1, int $rectX2, int $rectY2, int $x, int $y): bool {
        if ((((($x >= $rectX2) || ($y >= $rectY2)) || ($x <= $rectX1)) || ($y <= $rectY1))) {
            return false;
        } else {
            return true;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_RectangleCollisionUtil(): void {
    \org\allbinary\math\RectangleCollisionUtil::jclinit();
}

