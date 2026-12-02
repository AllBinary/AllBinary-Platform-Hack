// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class WorkSound extends \org\allbinary\media\audio\CompositeSound {
    public static bool $jci_WorkSound = false;
    public static dynamic $soundInterface = null;

    public static function jclinit(): void {
        if (self::$jci_WorkSound) {
            return;
        }
        self::$jci_WorkSound = true;
        self::$soundInterface = (new \org\allbinary\media\audio\WorkSound())->jinit_WorkSound_0();
    }

    public function initFields_WorkSound(): this {
        return $this;
    }
    public function jinit_WorkSound_0(): this {
        $this->jinit_CompositeSound_1('resource:/wav/work.wav');
        $this->initFields_WorkSound();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$soundInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkSound(): void {
    \org\allbinary\media\audio\WorkSound::jclinit();
}

