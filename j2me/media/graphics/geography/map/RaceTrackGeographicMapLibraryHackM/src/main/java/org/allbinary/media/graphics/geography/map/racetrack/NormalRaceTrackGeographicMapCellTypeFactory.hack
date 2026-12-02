// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class NormalRaceTrackGeographicMapCellTypeFactory extends \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellTypeFactory {
    public static bool $jci_NormalRaceTrackGeographicMapCellTypeFactory = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_NormalRaceTrackGeographicMapCellTypeFactory) {
            return;
        }
        self::$jci_NormalRaceTrackGeographicMapCellTypeFactory = true;
        self::$instanceC = (new \org\allbinary\media\graphics\geography\map\racetrack\NormalRaceTrackGeographicMapCellTypeFactory())->jinit_NormalRaceTrackGeographicMapCellTypeFactory_0();
    }

    public function initFields_NormalRaceTrackGeographicMapCellTypeFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function jinit_NormalRaceTrackGeographicMapCellTypeFactory_0(): this {
        $this->jinit_RaceTrackGeographicMapCellTypeFactory_0();
        $this->initFields_NormalRaceTrackGeographicMapCellTypeFactory();
        $this->EMPTY_CELL_TYPE = \org\allbinary\media\graphics\geography\map\racetrack\EmptyRaceRaceTrackGeographicMapCellTypeFactory::getInstance_0()->EMPTY_CELL_TYPE;
        $this->EASY_CELL_TYPE = $this->EMPTY_CELL_TYPE;
        $this->FINISH_LINE_ROAD_CELL_TYPE = $this->DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NormalRaceTrackGeographicMapCellTypeFactory(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\NormalRaceTrackGeographicMapCellTypeFactory::jclinit();
}

