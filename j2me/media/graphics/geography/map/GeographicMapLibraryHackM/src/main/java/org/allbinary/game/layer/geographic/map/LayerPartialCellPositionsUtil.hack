// Generated Code Do Not Modify
namespace org\allbinary\game\layer\geographic\map;

class LayerPartialCellPositionsUtil extends \java\lang\Object_ {
    public static bool $jci_LayerPartialCellPositionsUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LayerPartialCellPositionsUtil) {
            return;
        }
        self::$jci_LayerPartialCellPositionsUtil = true;
        self::$instance = (new \org\allbinary\game\layer\geographic\map\LayerPartialCellPositionsUtil())->jinit_LayerPartialCellPositionsUtil_0();
    }

    public function initFields_LayerPartialCellPositionsUtil(): this {
        return $this;
    }

    public function jinit_LayerPartialCellPositionsUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LayerPartialCellPositionsUtil();
        return $this;
    }
    public function getAll_3(dynamic $geographicMapInterface, dynamic $layerInterface, dynamic $reusableList): dynamic {
        $reusableList->clear_0();
        $topLeftGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow_2($layerInterface->getXP_0(), $layerInterface->getYP_0());
        $topRightGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow_2(\JR::i32($layerInterface->getXP_0() + $layerInterface->getWidth_0()), $layerInterface->getYP_0());
        $bottomLeftGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow_2($layerInterface->getXP_0(), \JR::i32($layerInterface->getYP_0() + $layerInterface->getHeight_0()));
        $bottomRightGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow_2(\JR::i32($layerInterface->getXP_0() + $layerInterface->getWidth_0()), \JR::i32($layerInterface->getYP_0() + $layerInterface->getHeight_0()));
        if ((!\JR::same($topLeftGeographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $reusableList->add_1($topLeftGeographicMapCellPosition);
        }
        if (((!\JR::same($topRightGeographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && ($topLeftGeographicMapCellPosition !== $topRightGeographicMapCellPosition))) {
            $reusableList->add_1($topRightGeographicMapCellPosition);
        }
        if (((!\JR::same($bottomLeftGeographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!$reusableList->contains_1($bottomLeftGeographicMapCellPosition)))) {
            $reusableList->add_1($bottomLeftGeographicMapCellPosition);
        }
        if (((!\JR::same($bottomRightGeographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!$reusableList->contains_1($bottomRightGeographicMapCellPosition)))) {
            $reusableList->add_1($bottomRightGeographicMapCellPosition);
        }
        return $reusableList;
    }
    public function getAllDXY_5(dynamic $geographicMapInterface, dynamic $layerInterface, int $dx, int $dy, dynamic $reusableList): dynamic {
        $reusableList->clear_0();
        $topLeftGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow_2(\JR::i32($layerInterface->getXP_0() + $dx), \JR::i32($layerInterface->getYP_0() + $dy));
        $topRightGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow_2(\JR::i32(\JR::i32($layerInterface->getXP_0() + $layerInterface->getWidth_0()) + $dx), \JR::i32($layerInterface->getYP_0() + $dy));
        $bottomLeftGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow_2(\JR::i32($layerInterface->getXP_0() + $dx), \JR::i32(\JR::i32($layerInterface->getYP_0() + $layerInterface->getHeight_0()) + $dy));
        $bottomRightGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow_2(\JR::i32(\JR::i32($layerInterface->getXP_0() + $layerInterface->getWidth_0()) + $dx), \JR::i32(\JR::i32($layerInterface->getYP_0() + $layerInterface->getHeight_0()) + $dy));
        if ((!\JR::same($topLeftGeographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $reusableList->add_1($topLeftGeographicMapCellPosition);
        }
        if (((!\JR::same($topRightGeographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && ($topLeftGeographicMapCellPosition !== $topRightGeographicMapCellPosition))) {
            $reusableList->add_1($topRightGeographicMapCellPosition);
        }
        if (((!\JR::same($bottomLeftGeographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!$reusableList->contains_1($bottomLeftGeographicMapCellPosition)))) {
            $reusableList->add_1($bottomLeftGeographicMapCellPosition);
        }
        if (((!\JR::same($bottomRightGeographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!$reusableList->contains_1($bottomRightGeographicMapCellPosition)))) {
            $reusableList->add_1($bottomRightGeographicMapCellPosition);
        }
        return $reusableList;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerPartialCellPositionsUtil(): void {
    \org\allbinary\game\layer\geographic\map\LayerPartialCellPositionsUtil::jclinit();
}

