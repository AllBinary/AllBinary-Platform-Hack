// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class BuildingSound extends \org\allbinary\media\audio\CompositeSound {
    public static bool $jci_BuildingSound = false;
    public static dynamic $soundInterface = null;

    public static function jclinit(): void {
        if (self::$jci_BuildingSound) {
            return;
        }
        self::$jci_BuildingSound = true;
        self::$soundInterface = (new \org\allbinary\media\audio\BuildingSound())->jinit_BuildingSound_0();
    }

    public function initFields_BuildingSound(): this {
        return $this;
    }
    public function jinit_BuildingSound_0(): this {
        $this->jinit_CompositeSound_1('resource:/wav/building.wav');
        $this->initFields_BuildingSound();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$soundInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_BuildingSound(): void {
    \org\allbinary\media\audio\BuildingSound::jclinit();
}

