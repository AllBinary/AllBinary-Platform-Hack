// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class FakeLayerManager extends \org\allbinary\game\layer\AllBinaryGameLayerManager implements \org\allbinary\media\graphics\geography\map\GeographicMapCompositeInterface {
    public dynamic $geographicMapInterfaceArray = null;
    public dynamic $cachedGeographicMapCellTypes = null;
    public static bool $jci_FakeLayerManager = false;

    public static function jclinit(): void {
        if (self::$jci_FakeLayerManager) {
            return;
        }
        self::$jci_FakeLayerManager = true;
    }

    public function initFields_FakeLayerManager(): this {
        $this->geographicMapInterfaceArray = \org\allbinary\media\graphics\geography\map\BasicGeographicMap::$NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
        $this->cachedGeographicMapCellTypes = \org\allbinary\media\graphics\geography\map\GeographicMapCellType::$NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
        return $this;
    }
    public function jinit_FakeLayerManager_1(dynamic $gameInfo): this {
        $this->jinit_AllBinaryGameLayerManager_3(\org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLACK, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE, $gameInfo);
        $this->initFields_FakeLayerManager();
        return $this;
    }
    public function getGeographicMapInterface_0(): dynamic {
        return $this->geographicMapInterfaceArray;
    }
    public function setGeographicMapInterface_1(dynamic $geographicMapInterfaceArray): void {
        $this->geographicMapInterfaceArray = $geographicMapInterfaceArray;
        $this->cachedGeographicMapCellTypes = \JR::newArray(\JR::alen($this->geographicMapInterfaceArray), null);
    }
    public function geographicMapCellTypeArray_0(): dynamic {
        return $this->cachedGeographicMapCellTypes;
    }
}

<<__DynamicallyCallable>>
function jclinit_FakeLayerManager(): void {
    \org\allbinary\game\layer\FakeLayerManager::jclinit();
}

