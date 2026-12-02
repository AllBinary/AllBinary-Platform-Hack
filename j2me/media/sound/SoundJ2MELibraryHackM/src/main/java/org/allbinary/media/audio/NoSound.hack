// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class NoSound extends \org\allbinary\media\audio\Sound {
    public static bool $jci_NoSound = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NoSound) {
            return;
        }
        self::$jci_NoSound = true;
        self::$instance = (new \org\allbinary\media\audio\NoSound())->jinit_NoSound_0();
    }

    public function initFields_NoSound(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_NoSound_0(): this {
        $this->jinit_Sound_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        $this->initFields_NoSound();
        $this->setPlayerP_1(\org\allbinary\media\audio\NoPlayer::$NO_PLAYER);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoSound(): void {
    \org\allbinary\media\audio\NoSound::jclinit();
}

