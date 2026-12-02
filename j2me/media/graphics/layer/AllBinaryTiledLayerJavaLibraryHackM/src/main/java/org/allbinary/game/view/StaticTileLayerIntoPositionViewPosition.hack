// Generated Code Do Not Modify
namespace org\allbinary\game\view;

class StaticTileLayerIntoPositionViewPosition extends \org\allbinary\view\ViewPosition {
    public static bool $jci_StaticTileLayerIntoPositionViewPosition = false;
    public static dynamic $tiledLayer = null;
    public static dynamic $layer = null;

    public static function jclinit(): void {
        if (self::$jci_StaticTileLayerIntoPositionViewPosition) {
            return;
        }
        self::$jci_StaticTileLayerIntoPositionViewPosition = true;
        self::$tiledLayer = \org\allbinary\layer\NullLayer::getInstance_0();
        self::$layer = \org\allbinary\layer\AllBinaryLayer::$NULL_ALLBINARY_LAYER;
    }

    public function initFields_StaticTileLayerIntoPositionViewPosition(): this {
        return $this;
    }
    public function jinit_StaticTileLayerIntoPositionViewPosition_0(): this {
        $this->jinit_ViewPosition_3(0, 0, 0);
        $this->initFields_StaticTileLayerIntoPositionViewPosition();
        return $this;
    }
    public function getX_0(): int {
        return \JR::arith('MINUS', parent::getX_0(), self::$tiledLayer->getXP_0());
    }
    public function getY_0(): int {
        return \JR::arith('MINUS', parent::getY_0(), self::$tiledLayer->getYP_0());
    }
    public function getZ_0(): int {
        return \JR::arith('MINUS', parent::getZ_0(), self::$tiledLayer->getZP_0());
    }
    public static function setTiledLayer_1(dynamic $tiledLayer): void {
        self::$tiledLayer = $tiledLayer;
    }
}

<<__DynamicallyCallable>>
function jclinit_StaticTileLayerIntoPositionViewPosition(): void {
    \org\allbinary\game\view\StaticTileLayerIntoPositionViewPosition::jclinit();
}

