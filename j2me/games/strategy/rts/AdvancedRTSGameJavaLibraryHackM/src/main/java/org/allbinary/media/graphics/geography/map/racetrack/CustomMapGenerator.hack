// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class CustomMapGenerator extends \org\allbinary\media\graphics\geography\map\racetrack\CustomMapGeneratorBase {
    public dynamic $customMapArray = null;
    public dynamic $raceTrackGeographicMap = null;
    public dynamic $geographicMapCellTypeFactory = null;
    public dynamic $dropCellPositionHistory = null;
    public static bool $jci_CustomMapGenerator = false;

    public static function jclinit(): void {
        if (self::$jci_CustomMapGenerator) {
            return;
        }
        self::$jci_CustomMapGenerator = true;
    }

    public function initFields_CustomMapGenerator(): this {
        $this->dropCellPositionHistory = \org\allbinary\media\graphics\geography\map\drop\DropCellPositionHistory::getInstance_0();
        return $this;
    }
    public function jinit_CustomMapGenerator_1(dynamic $raceTrackGeographicMap): this {
        $this->jinit_CustomMapGeneratorBase_0();
        $this->initFields_CustomMapGenerator();
        $this->raceTrackGeographicMap = $raceTrackGeographicMap;
        $this->geographicMapCellTypeFactory = $this->raceTrackGeographicMap->getGeographicMapCellTypeFactory_0();
        $mapArray = $raceTrackGeographicMap->getRaceTrackData_0()->getMapArray_0();
        $size2 = \JR::alen($mapArray->a[0]);
        $this->customMapArray = \JR::newArray2(\JR::alen($mapArray), $size2, 0);
        if (((\JR::alen($mapArray) != \JR::alen($this->customMapArray)) || (\JR::alen($mapArray->a[0]) != \JR::alen($this->customMapArray->a[0])))) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Array Incorrect'));
        }
        return $this;
    }
    public function copyMapIntoCustomMap_0(): void {
        $mapArray = $this->raceTrackGeographicMap->getRaceTrackData_0()->getMapArray_0();
        $startIndex2 = \JR::i32(\JR::alen($mapArray->a[0]) - 1);
        $index = \JR::i32(\JR::alen($mapArray) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $index2 = $startIndex2;
            for (; ($index2 >= 0); $index2 = \JR::i32($index2 - 1)) {
                $this->customMapArray->a[$index]->a[$index2] = $this->getCustomType_3($index2, $index, $mapArray->a[$index]->a[$index2]);
            }
        }
    }
    public function getCustomType_3(int $column, int $row, int $currentType): int {
        $emptyType = $this->geographicMapCellTypeFactory->getEmptyType_0();
        $geographicMapCellPositionFactory = $this->raceTrackGeographicMap->getGeographicMapCellPositionFactory_0();
        $cellPosition = $geographicMapCellPositionFactory->getAt_2($column, $row);
        if ($this->dropCellPositionHistory->isCellPositionWithDrop_1($cellPosition)) {
            $layer = $this->dropCellPositionHistory->getLayerInterface_1($cellPosition);
            if ((\JR::same($layer, \org\allbinary\layer\AllBinaryLayer::$NULL_ALLBINARY_LAYER))) {
                return $emptyType;
            }
            $rtsLayer = $layer;
            if ((!(($rtsLayer->getType_0() == \org\allbinary\game\layer\waypoint\WaypointLayer::getStaticType_0())))) {
                return $emptyType;
            }
        }
        return $currentType;
    }
    public function getCustomMapArray_0(): dynamic {
        return $this->customMapArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomMapGenerator(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\CustomMapGenerator::jclinit();
}

