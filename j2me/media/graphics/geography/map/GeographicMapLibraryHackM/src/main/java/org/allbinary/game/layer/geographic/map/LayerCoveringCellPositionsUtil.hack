// Generated Code Do Not Modify
namespace org\allbinary\game\layer\geographic\map;

class LayerCoveringCellPositionsUtil extends \java\lang\Object_ {
    public dynamic $cellPositionsUtil = null;
    public static bool $jci_LayerCoveringCellPositionsUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LayerCoveringCellPositionsUtil) {
            return;
        }
        self::$jci_LayerCoveringCellPositionsUtil = true;
        self::$instance = (new \org\allbinary\game\layer\geographic\map\LayerCoveringCellPositionsUtil())->jinit_LayerCoveringCellPositionsUtil_0();
    }

    public function initFields_LayerCoveringCellPositionsUtil(): this {
        $this->cellPositionsUtil = \org\allbinary\media\graphics\geography\map\CellPositionsUtil::getInstance_0();
        return $this;
    }

    public function jinit_LayerCoveringCellPositionsUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LayerCoveringCellPositionsUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getAllXY_5(dynamic $geographicMapInterface, dynamic $layerInterface, int $x, int $y, dynamic $reusableList): dynamic {
        $topLeftGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXY_2($x, $y);
        return $this->getAll_4($geographicMapInterface, $topLeftGeographicMapCellPosition, $layerInterface, $reusableList);
    }
    public function getAll_4(dynamic $geographicMapInterface, dynamic $topLeftGeographicMapCellPosition, dynamic $layerInterface, dynamic $reusableList): dynamic {
        $reusableList->clear_0();
        $columns = \JR::idiv($layerInterface->getWidth_0(), $geographicMapInterface->getAllBinaryTiledLayer_0()->getCellWidth_0());
        $rows = \JR::idiv($layerInterface->getHeight_0(), $geographicMapInterface->getAllBinaryTiledLayer_0()->getCellHeight_0());
        if (($columns == 0)) {
            $columns = 1;
        }
        if (($rows == 0)) {
            $rows = 1;
        }
        return $this->cellPositionsUtil->getAll_5($geographicMapInterface, $topLeftGeographicMapCellPosition, $columns, $rows, $reusableList);
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerCoveringCellPositionsUtil(): void {
    \org\allbinary\game\layer\geographic\map\LayerCoveringCellPositionsUtil::jclinit();
}

