// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class SelectSound extends \org\allbinary\media\audio\CompositeSound {
    public static bool $jci_SelectSound = false;
    public static dynamic $soundInterface = null;

    public static function jclinit(): void {
        if (self::$jci_SelectSound) {
            return;
        }
        self::$jci_SelectSound = true;
        self::$soundInterface = (new \org\allbinary\media\audio\SelectSound())->jinit_SelectSound_0();
    }

    public function initFields_SelectSound(): this {
        return $this;
    }
    public function jinit_SelectSound_0(): this {
        $this->jinit_CompositeSound_1('resource:/wav/select.wav');
        $this->initFields_SelectSound();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$soundInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_SelectSound(): void {
    \org\allbinary\media\audio\SelectSound::jclinit();
}

