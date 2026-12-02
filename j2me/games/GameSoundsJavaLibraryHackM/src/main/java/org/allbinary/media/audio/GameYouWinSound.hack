// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class GameYouWinSound extends \org\allbinary\media\audio\CompositeSound {
    public static bool $jci_GameYouWinSound = false;
    public static dynamic $soundInterface = null;

    public static function jclinit(): void {
        if (self::$jci_GameYouWinSound) {
            return;
        }
        self::$jci_GameYouWinSound = true;
        self::$soundInterface = (new \org\allbinary\media\audio\GameYouWinSound())->jinit_GameYouWinSound_0();
    }

    public function initFields_GameYouWinSound(): this {
        return $this;
    }
    public function jinit_GameYouWinSound_0(): this {
        $this->jinit_CompositeSound_1('resource:/wav/youwin.wav');
        $this->initFields_GameYouWinSound();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$soundInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameYouWinSound(): void {
    \org\allbinary\media\audio\GameYouWinSound::jclinit();
}

