// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class GameLayerUtil extends \java\lang\Object_ {
    public static bool $jci_GameLayerUtil = false;

    public static function jclinit(): void {
        if (self::$jci_GameLayerUtil) {
            return;
        }
        self::$jci_GameLayerUtil = true;
    }

    public function initFields_GameLayerUtil(): this {
        return $this;
    }
    public function jinit_GameLayerUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameLayerUtil();
        return $this;
    }
    public static function isOnScreen_1(dynamic $layer): bool {
        $displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $viewPosition = $layer->getViewPosition_0();
        return \org\allbinary\game\layer\GameLayerUtil::isInside_8($viewPosition->getX_0(), $viewPosition->getY_0(), $viewPosition->getX2_0(), $viewPosition->getY2_0(), 0, 0, $displayInfo->getLastWidth_0(), $displayInfo->getLastHeight_0());
    }
    public static function isInside_8(int $rectX1, int $rectY1, int $rectX2, int $rectY2, int $rect2X1, int $rect2Y1, int $rect2X2, int $rect2Y2): bool {
        if ((((($rectX1 > $rect2X1) && ($rectX2 < $rect2X2)) && ($rectY1 > $rect2Y1)) && ($rectY2 < $rect2Y2))) {
            return true;
        } else {
            return false;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GameLayerUtil(): void {
    \org\allbinary\game\layer\GameLayerUtil::jclinit();
}

