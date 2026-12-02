// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class GameBeginSound extends \org\allbinary\media\audio\CompositeSound {
    public static bool $jci_GameBeginSound = false;
    public static dynamic $soundInterface = null;

    public static function jclinit(): void {
        if (self::$jci_GameBeginSound) {
            return;
        }
        self::$jci_GameBeginSound = true;
        self::$soundInterface = (new \org\allbinary\media\audio\GameBeginSound())->jinit_GameBeginSound_0();
    }

    public function initFields_GameBeginSound(): this {
        return $this;
    }
    public function jinit_GameBeginSound_0(): this {
        $this->jinit_CompositeSound_1('resource:/wav/begin.wav');
        $this->initFields_GameBeginSound();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$soundInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameBeginSound(): void {
    \org\allbinary\media\audio\GameBeginSound::jclinit();
}

