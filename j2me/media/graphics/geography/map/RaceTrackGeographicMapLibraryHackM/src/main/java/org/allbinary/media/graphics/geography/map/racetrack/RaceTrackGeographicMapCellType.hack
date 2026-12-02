// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class RaceTrackGeographicMapCellType extends \org\allbinary\media\graphics\geography\map\GeographicMapCellType {
    public dynamic $name = null;
    public int $travelCost = 0;
    public static bool $jci_RaceTrackGeographicMapCellType = false;

    public static function jclinit(): void {
        if (self::$jci_RaceTrackGeographicMapCellType) {
            return;
        }
        self::$jci_RaceTrackGeographicMapCellType = true;
    }

    public function initFields_RaceTrackGeographicMapCellType(): this {
        return $this;
    }
    public function jinit_RaceTrackGeographicMapCellType_4(dynamic $name, int $type, int $travelCost, int $reset): this {
        $this->jinit_GeographicMapCellType_2($type, $reset);
        $this->initFields_RaceTrackGeographicMapCellType();
        $this->name = $name;
        $this->travelCost = $travelCost;
        return $this;
    }
    public function getTravelCost_0(): int {
        return $this->travelCost;
    }
}

<<__DynamicallyCallable>>
function jclinit_RaceTrackGeographicMapCellType(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellType::jclinit();
}

