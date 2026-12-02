// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class GeographicMapCellPositionArea extends \org\allbinary\game\layer\GeographicMapCellPositionAreaBase {
    public dynamic $cellPositionsUtil = null;
    public dynamic $layerCoveringCellPositionsUtil = null;
    public dynamic $reusableOccupyingGeographicMapCellPositionList = null;
    public dynamic $reusableSurroundingGeographicMapCellPositionList = null;
    public dynamic $surroundingCircularIndexUtil = null;
    public dynamic $layerInterface = null;
    public dynamic $LIST = null;
    public dynamic $occupyingGeographicMapCellPositionList = null;
    public dynamic $surroundingGeographicMapCellPositionList = null;
    public static bool $jci_GeographicMapCellPositionArea = false;

    public static function jclinit(): void {
        if (self::$jci_GeographicMapCellPositionArea) {
            return;
        }
        self::$jci_GeographicMapCellPositionArea = true;
    }

    public function initFields_GeographicMapCellPositionArea(): this {
        $this->cellPositionsUtil = \org\allbinary\media\graphics\geography\map\CellPositionsUtil::getInstance_0();
        $this->layerCoveringCellPositionsUtil = \org\allbinary\game\layer\geographic\map\LayerCoveringCellPositionsUtil::getInstance_0();
        $this->reusableOccupyingGeographicMapCellPositionList = (new \org\allbinary\util\BasicArrayListS())->jinit_BasicArrayListS_1(4);
        $this->reusableSurroundingGeographicMapCellPositionList = (new \org\allbinary\util\BasicArrayListS())->jinit_BasicArrayListS_1(12);
        $this->surroundingCircularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1(0);
        $this->LIST = \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0();
        $this->occupyingGeographicMapCellPositionList = $this->LIST;
        $this->surroundingGeographicMapCellPositionList = $this->LIST;
        return $this;
    }
    public function jinit_GeographicMapCellPositionArea_1(dynamic $layerInterface): this {
        $this->jinit_GeographicMapCellPositionAreaBase_0();
        $this->initFields_GeographicMapCellPositionArea();
        $this->layerInterface = $layerInterface;
        return $this;
    }
    public function update_1(dynamic $geographicMapInterface): void {
        $this->occupyingGeographicMapCellPositionList = $this->layerCoveringCellPositionsUtil->getAllXY_5($geographicMapInterface, $this->layerInterface, $this->layerInterface->getXP_0(), $this->layerInterface->getYP_0(), $this->reusableOccupyingGeographicMapCellPositionList);
        $this->surroundingGeographicMapCellPositionList = $this->cellPositionsUtil->getAllSurrounding_3($geographicMapInterface, $this->occupyingGeographicMapCellPositionList, $this->reusableSurroundingGeographicMapCellPositionList);
        $this->surroundingCircularIndexUtil->setSize_1($this->surroundingGeographicMapCellPositionList->size_0());
    }
    public function getOccupyingGeographicMapCellPositionList_0(): dynamic {
        return $this->occupyingGeographicMapCellPositionList;
    }
    public function getSurroundingGeographicMapCellPositionList_0(): dynamic {
        return $this->surroundingGeographicMapCellPositionList;
    }
    public function getNextSurroundingGeographicMapCellPosition_0(): dynamic {
        $geographicMapCellPosition = $this->surroundingGeographicMapCellPositionList->get_1($this->surroundingCircularIndexUtil->getIndex_0());
        $this->surroundingCircularIndexUtil->next_0();
        return $geographicMapCellPosition;
    }
}

<<__DynamicallyCallable>>
function jclinit_GeographicMapCellPositionArea(): void {
    \org\allbinary\game\layer\GeographicMapCellPositionArea::jclinit();
}

