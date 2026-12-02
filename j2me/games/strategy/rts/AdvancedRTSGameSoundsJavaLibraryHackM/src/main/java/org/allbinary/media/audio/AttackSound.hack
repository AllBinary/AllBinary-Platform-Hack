// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class AttackSound extends \org\allbinary\media\audio\CompositeSound {
    public static bool $jci_AttackSound = false;
    public static dynamic $soundInterface = null;

    public static function jclinit(): void {
        if (self::$jci_AttackSound) {
            return;
        }
        self::$jci_AttackSound = true;
        self::$soundInterface = (new \org\allbinary\media\audio\AttackSound())->jinit_AttackSound_0();
    }

    public function initFields_AttackSound(): this {
        return $this;
    }
    public function jinit_AttackSound_0(): this {
        $this->jinit_CompositeSound_1('resource:/wav/attack.wav');
        $this->initFields_AttackSound();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$soundInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_AttackSound(): void {
    \org\allbinary\media\audio\AttackSound::jclinit();
}

