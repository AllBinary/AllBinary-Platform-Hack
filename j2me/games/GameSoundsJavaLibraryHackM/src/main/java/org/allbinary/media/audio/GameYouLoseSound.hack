// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class GameYouLoseSound extends \org\allbinary\media\audio\CompositeSound {
    public static bool $jci_GameYouLoseSound = false;
    public static dynamic $soundInterface = null;

    public static function jclinit(): void {
        if (self::$jci_GameYouLoseSound) {
            return;
        }
        self::$jci_GameYouLoseSound = true;
        self::$soundInterface = (new \org\allbinary\media\audio\GameYouLoseSound())->jinit_GameYouLoseSound_0();
    }

    public function initFields_GameYouLoseSound(): this {
        return $this;
    }
    public function jinit_GameYouLoseSound_0(): this {
        $this->jinit_CompositeSound_1('resource:/wav/youlose.wav');
        $this->initFields_GameYouLoseSound();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$soundInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameYouLoseSound(): void {
    \org\allbinary\media\audio\GameYouLoseSound::jclinit();
}

