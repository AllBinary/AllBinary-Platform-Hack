// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class RaceTrackInfo extends \java\lang\Object_ {
    public dynamic $id = null;
    public dynamic $name = null;
    public dynamic $raceTrackFrictionProperties = null;
    public dynamic $foregroundBasicColor = null;
    public dynamic $backgroundBasicColor = null;
    public int $qualifyTime = 0;
    public int $worstContinuePosition = 0;
    public int $totalLaps = 0;
    public static bool $jci_RaceTrackInfo = false;

    public static function jclinit(): void {
        if (self::$jci_RaceTrackInfo) {
            return;
        }
        self::$jci_RaceTrackInfo = true;
    }

    public function initFields_RaceTrackInfo(): this {
        return $this;
    }
    public function jinit_RaceTrackInfo_8(dynamic $id, dynamic $name, dynamic $raceTrackFrictionProperties, dynamic $foregroundBasicColor, dynamic $backgroundBasicColor, int $qualifyTime, int $worstContinuePosition, int $totalLaps): this {
        $this->jinit_Object_0();
        $this->initFields_RaceTrackInfo();
        $this->id = $id;
        $this->name = $name;
        $this->raceTrackFrictionProperties = $raceTrackFrictionProperties;
        $this->backgroundBasicColor = $backgroundBasicColor;
        $this->foregroundBasicColor = $foregroundBasicColor;
        $this->qualifyTime = $qualifyTime;
        $this->worstContinuePosition = $worstContinuePosition;
        $this->totalLaps = $totalLaps;
        return $this;
    }
    public function getId_0(): dynamic {
        return $this->id;
    }
    public function setId_1(dynamic $id): void {
        $this->id = $id;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function setName_1(dynamic $name): void {
        $this->name = $name;
    }
    public function getQualifyTime_0(): int {
        return $this->qualifyTime;
    }
    public function setQualifyTime_1(int $qualifyTime): void {
        $this->qualifyTime = $qualifyTime;
    }
    public function getWorstContinuePosition_0(): int {
        return $this->worstContinuePosition;
    }
    public function setWorstContinuePosition_1(int $worstContinuePosition): void {
        $this->worstContinuePosition = $worstContinuePosition;
    }
    public function getTotalLaps_0(): int {
        return $this->totalLaps;
    }
    public function setTotalLaps_1(int $totalLaps): void {
        $this->totalLaps = $totalLaps;
    }
    public function getForegroundBasicColor_0(): dynamic {
        return $this->foregroundBasicColor;
    }
    public function setForegroundBasicColor_1(dynamic $foregroundBasicColor): void {
        $this->foregroundBasicColor = $foregroundBasicColor;
    }
    public function getBackgroundBasicColor_0(): dynamic {
        return $this->backgroundBasicColor;
    }
    public function setBackgroundBasicColor_1(dynamic $backgroundBasicColor): void {
        $this->backgroundBasicColor = $backgroundBasicColor;
    }
    public function getRaceTrackFrictionProperties_0(): dynamic {
        return $this->raceTrackFrictionProperties;
    }
    public function setRaceTrackFrictionProperties_1(dynamic $raceTrackFrictionProperties): void {
        $this->raceTrackFrictionProperties = $raceTrackFrictionProperties;
    }
}

<<__DynamicallyCallable>>
function jclinit_RaceTrackInfo(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackInfo::jclinit();
}

