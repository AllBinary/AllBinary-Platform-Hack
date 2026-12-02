// Generated Code Do Not Modify
namespace org\allbinary\math;

class RectangleCollisionPointUtil extends \java\lang\Object_ {
    public static bool $jci_RectangleCollisionPointUtil = false;

    public static function jclinit(): void {
        if (self::$jci_RectangleCollisionPointUtil) {
            return;
        }
        self::$jci_RectangleCollisionPointUtil = true;
    }

    public function initFields_RectangleCollisionPointUtil(): this {
        return $this;
    }
    public function jinit_RectangleCollisionPointUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RectangleCollisionPointUtil();
        return $this;
    }
    public static function allPointsInside_5(int $rectX1, int $rectY1, int $rectX2, int $rectY2, dynamic $list): bool {
        $rectangleCollisionUtil = \org\allbinary\math\RectangleCollisionUtil::getInstance_0();
        $point = \JR::nul();
        $index = $list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $point = $list->objectArray->a[$index];
            if ((!$rectangleCollisionUtil->isInside_6($rectX1, $rectY1, $rectX2, $rectY2, $point->getX_0(), $point->getY_0()))) {
                return false;
            }
        }
        return true;
    }
    public static function allPointsInsideCell_7(int $rectX1, int $rectY1, int $rectX2, int $rectY2, dynamic $list, int $xCellSize, int $yCellSize): bool {
        $rectangleCollisionUtil = \org\allbinary\math\RectangleCollisionUtil::getInstance_0();
        $point = \JR::nul();
        $index = $list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $point = $list->objectArray->a[$index];
            if ((!$rectangleCollisionUtil->isInside_6($rectX1, $rectY1, $rectX2, $rectY2, \JR::i32($point->getX_0() * $xCellSize), \JR::i32($point->getY_0() * $yCellSize)))) {
                return false;
            }
        }
        return true;
    }
}

<<__DynamicallyCallable>>
function jclinit_RectangleCollisionPointUtil(): void {
    \org\allbinary\math\RectangleCollisionPointUtil::jclinit();
}

