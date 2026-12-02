// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class GeographicMapCellPositionTracking extends \java\lang\Object_ {
    public dynamic $currentGeographicMapCellPosition = null;
    public dynamic $previousGeographicMapCellPosition = null;
    public dynamic $newGeographicMapCellPosition = null;
    public dynamic $currentCellType = null;
    public static bool $jci_GeographicMapCellPositionTracking = false;

    public static function jclinit(): void {
        if (self::$jci_GeographicMapCellPositionTracking) {
            return;
        }
        self::$jci_GeographicMapCellPositionTracking = true;
    }

    public function initFields_GeographicMapCellPositionTracking(): this {
        $this->currentGeographicMapCellPosition = \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $this->previousGeographicMapCellPosition = \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $this->newGeographicMapCellPosition = \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $this->currentCellType = \org\allbinary\media\graphics\geography\map\GeographicMapCellType::$NULL_GEOGRAPHIC_MAP_CELL_TYPE;
        return $this;
    }
    public function jinit_GeographicMapCellPositionTracking_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GeographicMapCellPositionTracking();
        return $this;
    }
    public function getCurrentOverCellType_1(dynamic $geographicMap): dynamic {
        $geographicMapCellPosition = $this->currentGeographicMapCellPosition;
        if (($geographicMapCellPosition !== $this->previousGeographicMapCellPosition)) {
            $this->currentCellType = $geographicMap->getCellTypeAt_1($geographicMapCellPosition);
        }
        return $this->currentCellType;
    }
    public function updateStart_2(dynamic $gameCanvasInterface, dynamic $layer): bool {
        if ((!\JR::same($gameCanvasInterface, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $geographicMapCompositeInterface = $gameCanvasInterface->getLayerManager_0();
            $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface_0()->a[0];
            $this->newGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXY_2(\JR::i32($layer->getXP_0() + $layer->getHalfWidth_0()), \JR::i32($layer->getYP_0() + $layer->getHalfHeight_0()));
            if (($this->newGeographicMapCellPosition !== $this->currentGeographicMapCellPosition)) {
                $this->currentGeographicMapCellPosition = $this->newGeographicMapCellPosition;
                return true;
            }
        }
        return false;
    }
    public function updateEnd_0(): bool {
        if (($this->currentGeographicMapCellPosition !== $this->previousGeographicMapCellPosition)) {
            $this->previousGeographicMapCellPosition = $this->currentGeographicMapCellPosition;
            return true;
        }
        return false;
    }
    public function getPreviousGeographicMapCellPosition_0(): dynamic {
        return $this->previousGeographicMapCellPosition;
    }
    public function getCurrentGeographicMapCellPosition_0(): dynamic {
        return $this->currentGeographicMapCellPosition;
    }
}

<<__DynamicallyCallable>>
function jclinit_GeographicMapCellPositionTracking(): void {
    \org\allbinary\media\graphics\geography\map\GeographicMapCellPositionTracking::jclinit();
}

