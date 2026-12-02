// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class SelectBuildingSound extends \org\allbinary\media\audio\CompositeSound {
    public static bool $jci_SelectBuildingSound = false;
    public static dynamic $soundInterface = null;

    public static function jclinit(): void {
        if (self::$jci_SelectBuildingSound) {
            return;
        }
        self::$jci_SelectBuildingSound = true;
        self::$soundInterface = (new \org\allbinary\media\audio\SelectBuildingSound())->jinit_SelectBuildingSound_0();
    }

    public function initFields_SelectBuildingSound(): this {
        return $this;
    }
    public function jinit_SelectBuildingSound_0(): this {
        $this->jinit_CompositeSound_1('resource:/wav/select_building.wav');
        $this->initFields_SelectBuildingSound();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$soundInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_SelectBuildingSound(): void {
    \org\allbinary\media\audio\SelectBuildingSound::jclinit();
}

