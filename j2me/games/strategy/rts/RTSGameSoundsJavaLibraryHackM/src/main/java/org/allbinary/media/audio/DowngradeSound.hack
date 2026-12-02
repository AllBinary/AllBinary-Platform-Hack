// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class DowngradeSound extends \org\allbinary\media\audio\CompositeSound {
    public static bool $jci_DowngradeSound = false;
    public static dynamic $soundInterface = null;

    public static function jclinit(): void {
        if (self::$jci_DowngradeSound) {
            return;
        }
        self::$jci_DowngradeSound = true;
        self::$soundInterface = (new \org\allbinary\media\audio\DowngradeSound())->jinit_DowngradeSound_0();
    }

    public function initFields_DowngradeSound(): this {
        return $this;
    }
    public function jinit_DowngradeSound_0(): this {
        $this->jinit_CompositeSound_1('resource:/wav/downgrade.wav');
        $this->initFields_DowngradeSound();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$soundInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_DowngradeSound(): void {
    \org\allbinary\media\audio\DowngradeSound::jclinit();
}

