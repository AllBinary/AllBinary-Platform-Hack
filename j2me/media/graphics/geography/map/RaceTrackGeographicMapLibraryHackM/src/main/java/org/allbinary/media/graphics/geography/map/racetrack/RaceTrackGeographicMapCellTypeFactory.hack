// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class RaceTrackGeographicMapCellTypeFactory extends \org\allbinary\media\graphics\geography\map\GeographicMapCellTypeFactory {
    public dynamic $EMPTY_CELL_TYPE = null;
    public dynamic $EASY_CELL_TYPE = null;
    public dynamic $BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = null;
    public dynamic $BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = null;
    public dynamic $TOP_LEFT_TURN_ROAD_CELL_TYPE = null;
    public dynamic $TOP_RIGHT_TURN_ROAD_CELL_TYPE = null;
    public dynamic $HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = null;
    public dynamic $VERTICAL_STRAIGHT_ROAD_CELL_TYPE = null;
    public dynamic $START_LINE_ROAD_CELL_TYPE = null;
    public dynamic $DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = null;
    public dynamic $FINISH_LINE_ROAD_CELL_TYPE = null;
    public static bool $jci_RaceTrackGeographicMapCellTypeFactory = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_RaceTrackGeographicMapCellTypeFactory) {
            return;
        }
        self::$jci_RaceTrackGeographicMapCellTypeFactory = true;
        self::$instanceC = (new \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellTypeFactory())->jinit_RaceTrackGeographicMapCellTypeFactory_0();
    }

    public function initFields_RaceTrackGeographicMapCellTypeFactory(): this {
        $this->EMPTY_CELL_TYPE = (new \org\allbinary\media\graphics\geography\map\GeographicMapCellType())->jinit_GeographicMapCellType_2(0, -1);
        $this->EASY_CELL_TYPE = $this->EMPTY_CELL_TYPE;
        $this->FINISH_LINE_ROAD_CELL_TYPE = \org\allbinary\media\graphics\geography\map\GeographicMapCellType::$NULL_GEOGRAPHIC_MAP_CELL_TYPE;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function jinit_RaceTrackGeographicMapCellTypeFactory_0(): this {
        $this->jinit_GeographicMapCellTypeFactory_0();
        $this->initFields_RaceTrackGeographicMapCellTypeFactory();
        $raceTrackGeographicMapCellTypes = \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellTypes::getInstance_0();
        $this->BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes->BOTTOM_LEFT_TURN_ROAD_CELL_TYPE;
        $this->BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes->BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE;
        $this->TOP_LEFT_TURN_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes->TOP_LEFT_TURN_ROAD_CELL_TYPE;
        $this->TOP_RIGHT_TURN_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes->TOP_RIGHT_TURN_ROAD_CELL_TYPE;
        $this->HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes->HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE;
        $this->VERTICAL_STRAIGHT_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes->VERTICAL_STRAIGHT_ROAD_CELL_TYPE;
        $this->START_LINE_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes->START_LINE_ROAD_CELL_TYPE;
        $this->DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes->DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
        return $this;
    }
    public function getStartType_0(): int {
        return $this->START_LINE_ROAD_CELL_TYPE->getType_0();
    }
    public function getEndType_0(): int {
        return $this->FINISH_LINE_ROAD_CELL_TYPE->getType_0();
    }
    public function getEmptyType_0(): int {
        return $this->EMPTY_CELL_TYPE->getType_0();
    }
    public function isPath_1(dynamic $cellType): bool {
        if ((($cellType !== $this->EMPTY_CELL_TYPE) && ($cellType !== $this->EASY_CELL_TYPE))) {
            return true;
        }
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_RaceTrackGeographicMapCellTypeFactory(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellTypeFactory::jclinit();
}

