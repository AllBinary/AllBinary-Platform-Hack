// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class BasicGeographicMap extends \org\allbinary\media\graphics\geography\map\SimpleGeographicMap implements \org\allbinary\media\graphics\geography\map\GeographicMapInterface {
    public dynamic $mathUtil = null;
    public dynamic $geographicMapCellPositionFactory = null;
    public dynamic $geographicMapCellPositionFactoryInterface = null;
    public dynamic $geographicMapCellTypeFactory = null;
    public static bool $jci_BasicGeographicMap = false;
    public static dynamic $NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = null;

    public static function jclinit(): void {
        if (self::$jci_BasicGeographicMap) {
            return;
        }
        self::$jci_BasicGeographicMap = true;
        self::$NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = \JR::newArray(0, null);
    }

    public function initFields_BasicGeographicMap(): this {
        $this->mathUtil = \org\allbinary\logic\math\MathUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicGeographicMap_9(dynamic $id, dynamic $name, dynamic $cellTypeIdToGeographicMapCellType, dynamic $tiledLayer, dynamic $foregroundBasicColor, dynamic $backgroundBasicColor, dynamic $geographicMapCellPositionFactoryInterface, dynamic $geographicMapCellPositionBaseFactory, dynamic $geographicMapCellTypeFactory): this {
        $this->jinit_SimpleGeographicMap_6($id, $name, $cellTypeIdToGeographicMapCellType, $tiledLayer, $foregroundBasicColor, $backgroundBasicColor);
        $this->initFields_BasicGeographicMap();
        $this->geographicMapCellPositionFactoryInterface = $geographicMapCellPositionFactoryInterface;
        $this->geographicMapCellPositionFactory = $geographicMapCellPositionBaseFactory->getInstance_1($this);
        $this->geographicMapCellTypeFactory = $geographicMapCellTypeFactory;
        return $this;
    }
    public function getCellPosition_2(int $direction, dynamic $oldGeographicMapCellPosition): dynamic {
        switch ($direction) {
                case 0:
                return $this->geographicMapCellPositionFactory->getAt_2(\JR::i32($oldGeographicMapCellPosition->getColumn_0() - 1), $oldGeographicMapCellPosition->getRow_0());
                case 1:
                return $this->geographicMapCellPositionFactory->getAt_2(\JR::i32($oldGeographicMapCellPosition->getColumn_0() + 1), $oldGeographicMapCellPosition->getRow_0());
                case 2:
                return $this->geographicMapCellPositionFactory->getAt_2($oldGeographicMapCellPosition->getColumn_0(), \JR::i32($oldGeographicMapCellPosition->getRow_0() - 1));
                case 3:
                return $this->geographicMapCellPositionFactory->getAt_2($oldGeographicMapCellPosition->getColumn_0(), \JR::i32($oldGeographicMapCellPosition->getRow_0() + 1));
            default:
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Only Four Directions'));
        }
    }
    public function getCellPositionNoThrow_2(int $direction, dynamic $oldGeographicMapCellPosition): dynamic {
        switch ($direction) {
                case 0:
                if ((\JR::i32($oldGeographicMapCellPosition->getColumn_0() - 1) >= 0)) {
                    return $this->geographicMapCellPositionFactory->getAt_2(\JR::i32($oldGeographicMapCellPosition->getColumn_0() - 1), $oldGeographicMapCellPosition->getRow_0());
                } else {
                    return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
                // FALLTHROUGH
                case 1:
                if ((\JR::i32($oldGeographicMapCellPosition->getColumn_0() + 1) < $this->getAllBinaryTiledLayer_0()->getColumns_0())) {
                    return $this->geographicMapCellPositionFactory->getAt_2(\JR::i32($oldGeographicMapCellPosition->getColumn_0() + 1), $oldGeographicMapCellPosition->getRow_0());
                } else {
                    return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
                // FALLTHROUGH
                case 2:
                if ((\JR::i32($oldGeographicMapCellPosition->getRow_0() - 1) >= 0)) {
                    return $this->geographicMapCellPositionFactory->getAt_2($oldGeographicMapCellPosition->getColumn_0(), \JR::i32($oldGeographicMapCellPosition->getRow_0() - 1));
                } else {
                    return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
                // FALLTHROUGH
                case 3:
                if ((\JR::i32($oldGeographicMapCellPosition->getRow_0() + 1) < $this->getAllBinaryTiledLayer_0()->getRows_0())) {
                    return $this->geographicMapCellPositionFactory->getAt_2($oldGeographicMapCellPosition->getColumn_0(), \JR::i32($oldGeographicMapCellPosition->getRow_0() + 1));
                } else {
                    return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
                // FALLTHROUGH
            default:
                return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
    }
    public function isOfFourDirections_2(dynamic $oldGeographicMapCellPosition, dynamic $newGeographicMapCellPosition): bool {
        $index = 0;
        for (; ($index < 4); $index = \JR::i32($index + 1)) {
            if (($newGeographicMapCellPosition === $this->getCellPositionNoThrow_2($index, $oldGeographicMapCellPosition))) {
                return true;
            }
        }
        return false;
    }
    public function getCellPositionAtXY_2(int $x, int $y): dynamic {
        $allBinaryTiledLayer = $this->getAllBinaryTiledLayer_0();
        $i_column = $this->mathUtil->abs_1(\JR::idiv($x, $allBinaryTiledLayer->getCellHeight_0()));
        $i_row = $this->mathUtil->abs_1(\JR::idiv($y, $allBinaryTiledLayer->getCellWidth_0()));
        return $this->geographicMapCellPositionFactory->getAt_2($i_column, $i_row);
    }
    public function getCellPositionAtXYNoThrow_2(int $x, int $y): dynamic {
        $allBinaryTiledLayer = $this->getAllBinaryTiledLayer_0();
        $i_column = $this->mathUtil->abs_1(\JR::idiv($x, $allBinaryTiledLayer->getCellHeight_0()));
        $i_row = $this->mathUtil->abs_1(\JR::idiv($y, $allBinaryTiledLayer->getCellWidth_0()));
        if ((($allBinaryTiledLayer->getColumns_0() > $i_column) && ($allBinaryTiledLayer->getRows_0() > $i_row))) {
            try {
                return $this->geographicMapCellPositionFactory->getAt_2($i_column, $i_row);
            } catch (\Throwable $jxN71751) {
                $jcN71751 = \JR::caught($jxN71751);
                if (($jcN71751 is \java\lang\Exception)) {
                    $e = $jcN71751;
                return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                } else {
                    throw $jxN71751;
                }
            }
        } else {
            return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
    }
    public function isOnMap_1(dynamic $geographicMapCellPosition): bool {
        $allBinaryTiledLayer = $this->getAllBinaryTiledLayer_0();
        $i_column = $geographicMapCellPosition->getColumn_0();
        $i_row = $geographicMapCellPosition->getRow_0();
        if ((($allBinaryTiledLayer->getColumns_0() > $i_column) && ($allBinaryTiledLayer->getRows_0() > $i_row))) {
            return true;
        } else {
            return false;
        }
    }
    public function getCellPositionAtNoThrow_5(int $x, int $y, int $x2, int $y2, dynamic $geographicMapCellPositionList): dynamic {
        $geographicMapCellPositionList->clear_0();
        $allBinaryTiledLayer = $this->getAllBinaryTiledLayer_0();
        $i_columnMin = $this->mathUtil->abs_1(\JR::idiv($x, $allBinaryTiledLayer->getCellHeight_0()));
        $i_rowMin = $this->mathUtil->abs_1(\JR::idiv($y, $allBinaryTiledLayer->getCellWidth_0()));
        $i_columnMax = \JR::i32($this->mathUtil->abs_1(\JR::idiv($x2, $allBinaryTiledLayer->getCellHeight_0())) + 1);
        $i_rowMax = \JR::i32($this->mathUtil->abs_1(\JR::idiv($y2, $allBinaryTiledLayer->getCellWidth_0())) + 1);
        $columnIndex = $i_columnMin;
        for (; ($columnIndex < $i_columnMax); $columnIndex = \JR::i32($columnIndex + 1)) {
            $rowIndex = $i_rowMin;
            for (; ($rowIndex < $i_rowMax); $rowIndex = \JR::i32($rowIndex + 1)) {
                if ((($allBinaryTiledLayer->getColumns_0() > $columnIndex) && ($allBinaryTiledLayer->getRows_0() > $rowIndex))) {
                    $geographicMapCellPositionList->add_1($this->geographicMapCellPositionFactory->getAt_2($columnIndex, $rowIndex));
                }
            }
        }
        return $geographicMapCellPositionList;
    }
    public function getCellPositionsAt_3(dynamic $layer, dynamic $currentCellPositionArray, dynamic $cellPositionArray): bool {
        $hasChanged = false;
        $size = \JR::alen($cellPositionArray);
        $size2 = \JR::alen($cellPositionArray->a[0]);
        $xPortion = \JR::idiv($layer->getXP_0(), (\JR::i32($size - 1)));
        $yPortion = \JR::idiv($layer->getYP_0(), (\JR::i32($size - 1)));
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $index2 = 0;
            for (; ($index2 < $size2); $index2 = \JR::i32($index2 + 1)) {
                $x = \JR::i32($xPortion * $index);
                $y = \JR::i32($yPortion * $index);
                $cellPositionArray->a[$index]->a[$index2] = $this->getCellPositionAtXY_2($x, $y);
                if ((!\JR::same($currentCellPositionArray->a[$index]->a[$index2], $cellPositionArray->a[$index]->a[$index2]))) {
                    $hasChanged = true;
                }
            }
        }
        return $hasChanged;
    }
    public function getCellTypeAtXY_2(int $x, int $y): dynamic {
        $cellPosition = $this->getCellPositionAtXY_2($x, $y);
        return $this->getCellTypeAt_1($cellPosition);
    }
    public function getGeographicMapCellPositionFactory_0(): dynamic {
        return $this->geographicMapCellPositionFactory;
    }
    public function getGeographicMapCellPositionFactoryInterface_0(): dynamic {
        return $this->geographicMapCellPositionFactoryInterface;
    }
    public function getGeographicMapCellTypeFactory_0(): dynamic {
        return $this->geographicMapCellTypeFactory;
    }
    public function getId_0(): dynamic {
        return parent::getId_0();
    }
    public function getName_0(): dynamic {
        return parent::getName_0();
    }
    public function reset_0(): void {
        parent::reset_0();
    }
    public function getAllBinaryTiledLayer_0(): dynamic {
        return parent::getAllBinaryTiledLayer_0();
    }
    public function getCellTypeFromMapCellTypeInt_1(int $cellTypeId): int {
        return parent::getCellTypeFromMapCellTypeInt_1($cellTypeId);
    }
    public function getCellTypeAt_1(dynamic $cellPosition): dynamic {
        return parent::getCellTypeAt_1($cellPosition);
    }
    public function getForegroundBasicColor_0(): dynamic {
        return parent::getForegroundBasicColor_0();
    }
    public function getBackgroundBasicColor_0(): dynamic {
        return parent::getBackgroundBasicColor_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGeographicMap(): void {
    \org\allbinary\media\graphics\geography\map\BasicGeographicMap::jclinit();
}

