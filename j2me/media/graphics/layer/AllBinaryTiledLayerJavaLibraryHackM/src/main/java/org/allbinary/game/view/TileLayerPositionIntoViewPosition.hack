// Generated Code Do Not Modify
namespace org\allbinary\game\view;

class TileLayerPositionIntoViewPosition extends \org\allbinary\view\ViewPosition {
    public dynamic $tiledLayer = null;
    public static bool $jci_TileLayerPositionIntoViewPosition = false;

    public static function jclinit(): void {
        if (self::$jci_TileLayerPositionIntoViewPosition) {
            return;
        }
        self::$jci_TileLayerPositionIntoViewPosition = true;
    }

    public function initFields_TileLayerPositionIntoViewPosition(): this {
        $this->tiledLayer = \org\allbinary\layer\NullLayer::getInstance_0();
        return $this;
    }
    public function jinit_TileLayerPositionIntoViewPosition_0(): this {
        $this->jinit_ViewPosition_3(0, 0, 0);
        $this->initFields_TileLayerPositionIntoViewPosition();
        return $this;
    }
    public function getX_0(): int {
        return \JR::arith('MINUS', parent::getX_0(), $this->tiledLayer->getXP_0());
    }
    public function getY_0(): int {
        return \JR::arith('MINUS', parent::getY_0(), $this->tiledLayer->getYP_0());
    }
    public function getZ_0(): int {
        return \JR::arith('MINUS', parent::getZ_0(), $this->tiledLayer->getZP_0());
    }
    public function setTiledLayer_1(dynamic $tiledLayer): void {
        $this->tiledLayer = $tiledLayer;
    }
}

<<__DynamicallyCallable>>
function jclinit_TileLayerPositionIntoViewPosition(): void {
    \org\allbinary\game\view\TileLayerPositionIntoViewPosition::jclinit();
}

