// Generated Code Do Not Modify
namespace org\allbinary\ag\weapon\media\audio;

class DropWeaponSound extends \org\allbinary\media\audio\CompositeSound {
    public static bool $jci_DropWeaponSound = false;
    public static dynamic $soundInterface = null;

    public static function jclinit(): void {
        if (self::$jci_DropWeaponSound) {
            return;
        }
        self::$jci_DropWeaponSound = true;
        self::$soundInterface = (new \org\allbinary\ag\weapon\media\audio\DropWeaponSound())->jinit_DropWeaponSound_0();
    }

    public function initFields_DropWeaponSound(): this {
        return $this;
    }
    public function jinit_DropWeaponSound_0(): this {
        $this->jinit_CompositeSound_1('resource:/wav/mine.wav');
        $this->initFields_DropWeaponSound();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$soundInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_DropWeaponSound(): void {
    \org\allbinary\ag\weapon\media\audio\DropWeaponSound::jclinit();
}

