// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class UpgradeSound extends \org\allbinary\media\audio\CompositeSound {
    public static bool $jci_UpgradeSound = false;
    public static dynamic $soundInterface = null;

    public static function jclinit(): void {
        if (self::$jci_UpgradeSound) {
            return;
        }
        self::$jci_UpgradeSound = true;
        self::$soundInterface = (new \org\allbinary\media\audio\UpgradeSound())->jinit_UpgradeSound_0();
    }

    public function initFields_UpgradeSound(): this {
        return $this;
    }
    public function jinit_UpgradeSound_0(): this {
        $this->jinit_CompositeSound_1('resource:/wav/upgrade.wav');
        $this->initFields_UpgradeSound();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$soundInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_UpgradeSound(): void {
    \org\allbinary\media\audio\UpgradeSound::jclinit();
}

