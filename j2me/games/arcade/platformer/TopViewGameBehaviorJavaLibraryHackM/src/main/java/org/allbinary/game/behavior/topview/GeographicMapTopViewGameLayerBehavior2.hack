// Generated Code Do Not Modify
namespace org\allbinary\game\behavior\topview;

class GeographicMapTopViewGameLayerBehavior2 extends \org\allbinary\game\behavior\topview\GeographicMapTopViewLayerBehavior {
    public dynamic $gravityUtil = null;
    public dynamic $geographicMapBehavior = null;
    public bool $autoStepBlocks = false;
    public int $offsetY = 0;
    public dynamic $previousGeographicMapCellPosition = null;
    public static bool $jci_GeographicMapTopViewGameLayerBehavior2 = false;

    public static function jclinit(): void {
        if (self::$jci_GeographicMapTopViewGameLayerBehavior2) {
            return;
        }
        self::$jci_GeographicMapTopViewGameLayerBehavior2 = true;
    }

    public function initFields_GeographicMapTopViewGameLayerBehavior2(): this {
        $this->gravityUtil = \org\allbinary\game\physics\acceleration\GravityUtil::getInstance_0();
        $this->geographicMapBehavior = (new \org\allbinary\media\graphics\geography\map\MultiGeographicMapBehavior())->jinit_MultiGeographicMapBehavior_0();
        $this->previousGeographicMapCellPosition = \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        return $this;
    }
    public function jinit_GeographicMapTopViewGameLayerBehavior2_3(int $maxGravityActionIndex, bool $autoStepBlocks, int $offsetY): this {
        $this->jinit_GeographicMapTopViewLayerBehavior_1($maxGravityActionIndex);
        $this->initFields_GeographicMapTopViewGameLayerBehavior2();
        $this->autoStepBlocks = $autoStepBlocks;
        $this->offsetY = $offsetY;
        return $this;
    }
    public function gravity_4(dynamic $velocityProperties, dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $geographicMapCellPosition): void {
        if ((!\JR::same($geographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $this->geographicMapBehavior->getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition);
            $hasSolidBlock = $this->hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray);
            if ((!$hasSolidBlock)) {
                $this->gravityUtil->process_2($velocityProperties, $this->gravityUtil->GAME_GRAVITY_VELOCITY);
                $velocityProperties->limitXYToForwardAndReverseMaxVelocity_0();
                $this->gravity_0();
            } else {
            }
        }
    }
    public function getPositionTopLeft_4(dynamic $geographicMapInterfaceArray, dynamic $layer, int $x, int $y): dynamic {
        $xCellPosition = \JR::i32($layer->getXP_0() + \JR::i32(-$x));
        $yCellPosition = \JR::i32($layer->getYP_0() + \JR::i32(-$y));
        return $geographicMapInterfaceArray->a[0]->getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition);
    }
    public function getPositionTopRight_4(dynamic $geographicMapInterfaceArray, dynamic $layer, int $x, int $y): dynamic {
        $xCellPosition = \JR::i32(\JR::i32($layer->getXP_0() + \JR::i32(-$x)) + $layer->getWidth_0());
        $yCellPosition = \JR::i32($layer->getYP_0() + \JR::i32(-$y));
        return $geographicMapInterfaceArray->a[0]->getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition);
    }
    public function getPositionBottomLeft_4(dynamic $geographicMapInterfaceArray, dynamic $layer, int $x, int $y): dynamic {
        $xCellPosition = \JR::i32($layer->getXP_0() + \JR::i32(-$x));
        $yCellPosition = \JR::i32(\JR::i32($layer->getYP_0() + \JR::i32(-$y)) + $layer->getHeight_0());
        return $geographicMapInterfaceArray->a[0]->getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition);
    }
    public function getPositionBottomRight_4(dynamic $geographicMapInterfaceArray, dynamic $layer, int $x, int $y): dynamic {
        $xCellPosition = \JR::i32(\JR::i32($layer->getXP_0() + \JR::i32(-$x)) + $layer->getWidth_0());
        $yCellPosition = \JR::i32(\JR::i32($layer->getYP_0() + \JR::i32(-$y)) + $layer->getHeight_0());
        return $geographicMapInterfaceArray->a[0]->getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition);
    }
    public function getLeftPosition_2(dynamic $geographicMapInterfaceArray, dynamic $layer): dynamic {
        $xCellPosition = $layer->getXP_0();
        $yCellPosition = \JR::i32($layer->getYP_0() + $layer->getHeight_0());
        return $geographicMapInterfaceArray->a[0]->getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition);
    }
    public function getRightPosition_2(dynamic $geographicMapInterfaceArray, dynamic $layer): dynamic {
        $xCellPosition = \JR::i32($layer->getXP_0() + $layer->getWidth_0());
        $yCellPosition = \JR::i32($layer->getYP_0() + $layer->getHeight_0());
        return $geographicMapInterfaceArray->a[0]->getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition);
    }
    public function getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $velocityProperties, dynamic $layer, int $x, int $y): dynamic {
        $geographicMapCellPosition = \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $topLeftGeographicMapCellPosition = $this->getPositionTopLeft_4($geographicMapInterfaceArray, $layer, $x, $y);
        $geographicMapCellPosition = $this->getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5($geographicMapInterfaceArray, $geographicMapCellTypeArray, $topLeftGeographicMapCellPosition, $velocityProperties, $layer);
        if ((\JR::same($geographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        $topRightGeographicMapCellPosition = $this->getPositionTopRight_4($geographicMapInterfaceArray, $layer, $x, $y);
        $geographicMapCellPosition = $this->getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5($geographicMapInterfaceArray, $geographicMapCellTypeArray, $topRightGeographicMapCellPosition, $velocityProperties, $layer);
        if ((\JR::same($geographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        $bottomLeftGeographicMapCellPosition = $this->getPositionBottomLeft_4($geographicMapInterfaceArray, $layer, $x, $y);
        $geographicMapCellPosition = $this->getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5($geographicMapInterfaceArray, $geographicMapCellTypeArray, $bottomLeftGeographicMapCellPosition, $velocityProperties, $layer);
        if ((\JR::same($geographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        $bottomRightGeographicMapCellPosition = $this->getPositionBottomRight_4($geographicMapInterfaceArray, $layer, $x, $y);
        $geographicMapCellPosition = $this->getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5($geographicMapInterfaceArray, $geographicMapCellTypeArray, $bottomRightGeographicMapCellPosition, $velocityProperties, $layer);
        if ((\JR::same($geographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
        } else {
        }
        return $geographicMapCellPosition;
    }
    public function getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $geographicMapCellPosition, dynamic $velocityProperties, dynamic $layer): dynamic {
        if ((!\JR::same($geographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $possibleStepGeographicMapCellPosition = $geographicMapCellPosition;
            $tiledLayer = $geographicMapInterfaceArray->a[0]->getAllBinaryTiledLayer_0();
            if ((((($possibleStepGeographicMapCellPosition->getColumn_0() > 0) && ($possibleStepGeographicMapCellPosition->getRow_0() > 0)) && ($possibleStepGeographicMapCellPosition->getColumn_0() < $tiledLayer->getColumns_0())) && ($possibleStepGeographicMapCellPosition->getRow_0() < $tiledLayer->getRows_0()))) {
                $this->geographicMapBehavior->getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $possibleStepGeographicMapCellPosition);
                $hasSolidBlock = $this->hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray);
                $hasOffMap = $this->isOffMap_2($geographicMapInterfaceArray, $geographicMapCellTypeArray);
                if (($hasSolidBlock || $hasOffMap)) {
                    $this->previousGeographicMapCellPosition = \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                } else {
                    $this->previousGeographicMapCellPosition = $possibleStepGeographicMapCellPosition;
                    return $possibleStepGeographicMapCellPosition;
                }
            }
        } else {
        }
        $this->previousGeographicMapCellPosition = \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    public function moveAndLand_7(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $geographicMapCellPosition, dynamic $velocityProperties, dynamic $layer, int $x, int $y): void {
        if ((!\JR::same($geographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $topViewCharacterInterface = ($layer);
            $topViewCharacterInterface->terrainMove_4($geographicMapInterfaceArray, $geographicMapCellTypeArray, $x, $y);
        } else {
        }
    }
    public function move_6(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $velocityProperties, dynamic $layer, int $x, int $y): bool {
        $geographicMapCellPosition = $this->getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6($geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer, $x, $y);
        $this->moveAndLand_7($geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition, $velocityProperties, $layer, $x, $y);
        if ((\JR::same($geographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return false;
        } else {
            return true;
        }
    }
    public function left_4(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $velocityProperties, dynamic $layer): void {
        $geographicMapCellPosition = $this->getLeftPosition_2($geographicMapInterfaceArray, $layer);
        if ((!\JR::same($geographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $possibleStepGeographicMapCellPosition = $geographicMapInterfaceArray->a[0]->getGeographicMapCellPositionFactory_0()->getAt_2($geographicMapCellPosition->getColumn_0(), \JR::i32($geographicMapCellPosition->getRow_0() - 1));
            $this->geographicMapBehavior->getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $possibleStepGeographicMapCellPosition);
            $hasSolidBlock = $this->hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray);
            if ($hasSolidBlock) {
                if ($this->autoStepBlocks) {
                    $topViewCharacterInterface = ($layer);
                    $topViewCharacterInterface->leftp_0();
                } else {
                    $velocityProperties->getVelocityXBasicDecimalP_0()->setint_1(0);
                }
            } else {
                $topViewCharacterInterface = ($layer);
                $topViewCharacterInterface->leftp_0();
            }
        }
    }
    public function right_4(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $velocityProperties, dynamic $layer): void {
        $geographicMapCellPosition = $this->getRightPosition_2($geographicMapInterfaceArray, $layer);
        if ((!\JR::same($geographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $possibleStepGeographicMapCellPosition = $geographicMapInterfaceArray->a[0]->getGeographicMapCellPositionFactory_0()->getAt_2($geographicMapCellPosition->getColumn_0(), \JR::i32($geographicMapCellPosition->getRow_0() - 1));
            $this->geographicMapBehavior->getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $possibleStepGeographicMapCellPosition);
            $hasSolidBlock = $this->hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray);
            if ($hasSolidBlock) {
                if ($this->autoStepBlocks) {
                    $topViewCharacterInterface = ($layer);
                    $topViewCharacterInterface->rightp_0();
                } else {
                    $velocityProperties->getVelocityXBasicDecimalP_0()->setint_1(0);
                }
            } else {
                $topViewCharacterInterface = ($layer);
                $topViewCharacterInterface->rightp_0();
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GeographicMapTopViewGameLayerBehavior2(): void {
    \org\allbinary\game\behavior\topview\GeographicMapTopViewGameLayerBehavior2::jclinit();
}

