// Generated Code Do Not Modify
namespace org\allbinary\game\view;

class TileLayerPositionIntoViewPositionUtil extends \java\lang\Object_ {
    public static bool $jci_TileLayerPositionIntoViewPositionUtil = false;

    public static function jclinit(): void {
        if (self::$jci_TileLayerPositionIntoViewPositionUtil) {
            return;
        }
        self::$jci_TileLayerPositionIntoViewPositionUtil = true;
    }

    public function initFields_TileLayerPositionIntoViewPositionUtil(): this {
        return $this;
    }

    public function jinit_TileLayerPositionIntoViewPositionUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TileLayerPositionIntoViewPositionUtil();
        return $this;
    }
    public static function init_2(dynamic $gameCanvasInterface, dynamic $viewPosition): void {
        $geographicMapCompositeInterface = $gameCanvasInterface->getLayerManager_0();
        $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface_0()->a[0];
        $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer_0();
        $viewPosition->setTiledLayer_1($tiledLayer);
    }
}

<<__DynamicallyCallable>>
function jclinit_TileLayerPositionIntoViewPositionUtil(): void {
    \org\allbinary\game\view\TileLayerPositionIntoViewPositionUtil::jclinit();
}

