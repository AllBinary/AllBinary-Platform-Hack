// Generated Code Do Not Modify
namespace org\allbinary\collision;

class RectangleCollisionUtil extends \java\lang\Object_ {
    public static bool $jci_RectangleCollisionUtil = false;

    public static function jclinit(): void {
        if (self::$jci_RectangleCollisionUtil) {
            return;
        }
        self::$jci_RectangleCollisionUtil = true;
    }

    public function initFields_RectangleCollisionUtil(): this {
        return $this;
    }
    public function jinit_RectangleCollisionUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RectangleCollisionUtil();
        return $this;
    }
    public static function isCollision_2_Rectangle_GPoint(dynamic $rectangle, dynamic $point): bool {
        if ((((($point->getX_0() > (\JR::i32($rectangle->x + $rectangle->getWidth_0()))) || ($point->getY_0() > (\JR::i32($rectangle->y + $rectangle->getHeight_0())))) || ($point->getX_0() < $rectangle->x)) || ($point->getY_0() < $rectangle->y))) {
            return false;
        } else {
            return true;
        }
    }
    public static function isCollision_2_Rectangle_Rectangle(dynamic $rectangle1, dynamic $rectangle2): bool {
        return \org\allbinary\collision\RectangleCollisionUtil::isCollision_8($rectangle1->x, $rectangle1->y, \JR::i32($rectangle1->x + $rectangle1->width), \JR::i32($rectangle1->y + $rectangle1->height), $rectangle2->x, $rectangle2->y, \JR::i32($rectangle2->x + $rectangle2->width), \JR::i32($rectangle2->y + $rectangle2->height));
    }
    public static function isCollision_8(int $rectX1, int $rectY1, int $rectX2, int $rectY2, int $rect2X1, int $rect2Y1, int $rect2X2, int $rect2Y2): bool {
        if ((((($rect2X1 >= $rectX2) || ($rect2Y1 >= $rectY2)) || ($rect2X2 <= $rectX1)) || ($rect2Y2 <= $rectY1))) {
            return false;
        } else {
            return true;
        }
    }
    public static function isCollision_2(dynamic $a1, dynamic $a2): bool {
        if ((\JR::isA($a1, 'Rectangle') || $a1 === null) && (\JR::isA($a2, 'GPoint') || $a2 === null)) {
            return self::isCollision_2_Rectangle_GPoint($a1, $a2);
        }
        if ((\JR::isA($a1, 'Rectangle') || $a1 === null) && (\JR::isA($a2, 'Rectangle') || $a2 === null)) {
            return self::isCollision_2_Rectangle_Rectangle($a1, $a2);
        }
        return self::isCollision_2_Rectangle_GPoint($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_RectangleCollisionUtil(): void {
    \org\allbinary\collision\RectangleCollisionUtil::jclinit();
}

