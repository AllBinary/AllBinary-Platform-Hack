// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class ErrorSound extends \org\allbinary\media\audio\CompositeSound {
    public static bool $jci_ErrorSound = false;
    public static dynamic $soundInterface = null;

    public static function jclinit(): void {
        if (self::$jci_ErrorSound) {
            return;
        }
        self::$jci_ErrorSound = true;
        self::$soundInterface = (new \org\allbinary\media\audio\ErrorSound())->jinit_ErrorSound_0();
    }

    public function initFields_ErrorSound(): this {
        return $this;
    }
    public function jinit_ErrorSound_0(): this {
        $this->jinit_CompositeSound_1('resource:/wav/error.wav');
        $this->initFields_ErrorSound();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$soundInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_ErrorSound(): void {
    \org\allbinary\media\audio\ErrorSound::jclinit();
}

