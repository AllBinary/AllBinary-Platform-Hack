// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class RaceTrackRoadsGeographicMapCellHistoryFactory extends \java\lang\Object_ {
    public static bool $jci_RaceTrackRoadsGeographicMapCellHistoryFactory = false;
    public static dynamic $geographicMapCellHistory = null;

    public static function jclinit(): void {
        if (self::$jci_RaceTrackRoadsGeographicMapCellHistoryFactory) {
            return;
        }
        self::$jci_RaceTrackRoadsGeographicMapCellHistoryFactory = true;
        self::$geographicMapCellHistory = (new \org\allbinary\media\graphics\geography\map\GeographicMapCellHistory())->jinit_GeographicMapCellHistory_0();
    }

    public function initFields_RaceTrackRoadsGeographicMapCellHistoryFactory(): this {
        return $this;
    }
    public function jinit_RaceTrackRoadsGeographicMapCellHistoryFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RaceTrackRoadsGeographicMapCellHistoryFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$geographicMapCellHistory;
    }
}

<<__DynamicallyCallable>>
function jclinit_RaceTrackRoadsGeographicMapCellHistoryFactory(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackRoadsGeographicMapCellHistoryFactory::jclinit();
}

