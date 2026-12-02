// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class FinalPositionRaceTrackFactory extends \java\lang\Object_ {
    public static bool $jci_FinalPositionRaceTrackFactory = false;
    public static int $FIRST_POSITION = 1;
    public static int $index = 0;

    public static function jclinit(): void {
        if (self::$jci_FinalPositionRaceTrackFactory) {
            return;
        }
        self::$jci_FinalPositionRaceTrackFactory = true;
        self::$index = self::$FIRST_POSITION;
    }

    public function initFields_FinalPositionRaceTrackFactory(): this {
        return $this;
    }
    public function jinit_FinalPositionRaceTrackFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FinalPositionRaceTrackFactory();
        return $this;
    }
    public static function getInstance_0(): int {
        return (() ==> { $jt = self::$index; self::$index = \JR::i32($jt + 1); return $jt; })();
    }
    public static function reset_0(): void {
        self::$index = self::$FIRST_POSITION;
    }
}

<<__DynamicallyCallable>>
function jclinit_FinalPositionRaceTrackFactory(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\FinalPositionRaceTrackFactory::jclinit();
}

