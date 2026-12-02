// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class FireworksSound extends \org\allbinary\media\audio\CompositeSound {
    public static bool $jci_FireworksSound = false;
    public static dynamic $soundInterface = null;

    public static function jclinit(): void {
        if (self::$jci_FireworksSound) {
            return;
        }
        self::$jci_FireworksSound = true;
        self::$soundInterface = (new \org\allbinary\media\audio\FireworksSound())->jinit_FireworksSound_0();
    }

    public function initFields_FireworksSound(): this {
        return $this;
    }
    public function jinit_FireworksSound_0(): this {
        $this->jinit_CompositeSound_1('resource:/wav/fireworks.wav');
        $this->initFields_FireworksSound();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$soundInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_FireworksSound(): void {
    \org\allbinary\media\audio\FireworksSound::jclinit();
}

