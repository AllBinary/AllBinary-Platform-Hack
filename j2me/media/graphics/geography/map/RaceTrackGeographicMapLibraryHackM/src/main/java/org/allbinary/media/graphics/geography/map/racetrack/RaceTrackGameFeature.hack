// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class RaceTrackGameFeature extends \org\allbinary\game\configuration\feature\GameFeature {
    public static bool $jci_RaceTrackGameFeature = false;
    public static dynamic $MINI_MAP = null;
    public static dynamic $AUTO_FINISH_AI = null;

    public static function jclinit(): void {
        if (self::$jci_RaceTrackGameFeature) {
            return;
        }
        self::$jci_RaceTrackGameFeature = true;
        self::$MINI_MAP = (new \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGameFeature())->jinit_RaceTrackGameFeature_1('Mini Map');
        self::$AUTO_FINISH_AI = (new \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGameFeature())->jinit_RaceTrackGameFeature_1('Auto Finish AI');
    }

    public function initFields_RaceTrackGameFeature(): this {
        return $this;
    }
    public function jinit_RaceTrackGameFeature_1(dynamic $name): this {
        $this->jinit_GameFeature_1($name);
        $this->initFields_RaceTrackGameFeature();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_RaceTrackGameFeature(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGameFeature::jclinit();
}

