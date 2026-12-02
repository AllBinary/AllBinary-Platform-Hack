// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class TiledLayerFactory extends \java\lang\Object_ {
    public static bool $jci_TiledLayerFactory = false;

    public static function jclinit(): void {
        if (self::$jci_TiledLayerFactory) {
            return;
        }
        self::$jci_TiledLayerFactory = true;
    }

    public function initFields_TiledLayerFactory(): this {
        return $this;
    }

    public function jinit_TiledLayerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TiledLayerFactory();
        return $this;
    }
    public function getInstance_1(dynamic $raceTrackData): dynamic {
        $mapArray = $raceTrackData->getMapArray_0();
        return (new \javax\microedition\lcdui\game\TiledLayer())->jinit_TiledLayer_5(\JR::alen($mapArray->a[0]), \JR::alen($mapArray), $raceTrackData->getTileSetImage_0(), $raceTrackData->getCellWidth_0(), $raceTrackData->getCellHeight_0());
    }
    public function getMiniInstance_1(dynamic $raceTrackData): dynamic {
        $mapArray = $raceTrackData->getMapArray_0();
        return (new \javax\microedition\lcdui\game\TiledLayer())->jinit_TiledLayer_5(\JR::alen($mapArray->a[0]), \JR::alen($mapArray), $raceTrackData->getMiniTileSetImage_0(), $raceTrackData->getMiniCellWidth_0(), $raceTrackData->getMiniCellHeight_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_TiledLayerFactory(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\TiledLayerFactory::jclinit();
}

