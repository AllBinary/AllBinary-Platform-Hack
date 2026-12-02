// Generated Code Do Not Modify
namespace org\allbinary\ag\weapon\media\audio;

class ExplosionBasicSound extends \org\allbinary\media\audio\CompositeSound {
    public static bool $jci_ExplosionBasicSound = false;
    public static dynamic $soundInterface = null;

    public static function jclinit(): void {
        if (self::$jci_ExplosionBasicSound) {
            return;
        }
        self::$jci_ExplosionBasicSound = true;
        self::$soundInterface = (new \org\allbinary\ag\weapon\media\audio\ExplosionBasicSound())->jinit_ExplosionBasicSound_0();
    }

    public function initFields_ExplosionBasicSound(): this {
        return $this;
    }
    public function jinit_ExplosionBasicSound_0(): this {
        $this->jinit_CompositeSound_1('resource:/wav/explosion.wav');
        $this->initFields_ExplosionBasicSound();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$soundInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_ExplosionBasicSound(): void {
    \org\allbinary\ag\weapon\media\audio\ExplosionBasicSound::jclinit();
}

