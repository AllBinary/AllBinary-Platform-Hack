// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class RaceTrackGeographicMapCellTypes extends \java\lang\Object_ {
    public dynamic $BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = null;
    public dynamic $BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = null;
    public dynamic $TOP_LEFT_TURN_ROAD_CELL_TYPE = null;
    public dynamic $TOP_RIGHT_TURN_ROAD_CELL_TYPE = null;
    public dynamic $HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = null;
    public dynamic $VERTICAL_STRAIGHT_ROAD_CELL_TYPE = null;
    public dynamic $START_LINE_ROAD_CELL_TYPE = null;
    public dynamic $DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = null;
    public static bool $jci_RaceTrackGeographicMapCellTypes = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RaceTrackGeographicMapCellTypes) {
            return;
        }
        self::$jci_RaceTrackGeographicMapCellTypes = true;
        self::$instance = (new \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellTypes())->jinit_RaceTrackGeographicMapCellTypes_0();
    }

    public function initFields_RaceTrackGeographicMapCellTypes(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_RaceTrackGeographicMapCellTypes_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RaceTrackGeographicMapCellTypes();
        $this->BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = (new \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellType())->jinit_RaceTrackGeographicMapCellType_4('Bottom Left Turn', 1, 1, 0);
        $this->BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = (new \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellType())->jinit_RaceTrackGeographicMapCellType_4('Bottom Right Turn', 2, 1, 0);
        $this->TOP_LEFT_TURN_ROAD_CELL_TYPE = (new \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellType())->jinit_RaceTrackGeographicMapCellType_4('Top Left Turn', 3, 1, 0);
        $this->TOP_RIGHT_TURN_ROAD_CELL_TYPE = (new \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellType())->jinit_RaceTrackGeographicMapCellType_4('Top Right Turne', 4, 1, 0);
        $this->HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = (new \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellType())->jinit_RaceTrackGeographicMapCellType_4('Horizontal Straight', 5, 1, 0);
        $this->VERTICAL_STRAIGHT_ROAD_CELL_TYPE = (new \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellType())->jinit_RaceTrackGeographicMapCellType_4('Vertical Straight', 6, 1, 0);
        $this->START_LINE_ROAD_CELL_TYPE = (new \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellType())->jinit_RaceTrackGeographicMapCellType_4('Start Line', 7, 1, 0);
        $this->DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = (new \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellType())->jinit_RaceTrackGeographicMapCellType_4('Finish Line', 8, 1, 0);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_RaceTrackGeographicMapCellTypes(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellTypes::jclinit();
}

