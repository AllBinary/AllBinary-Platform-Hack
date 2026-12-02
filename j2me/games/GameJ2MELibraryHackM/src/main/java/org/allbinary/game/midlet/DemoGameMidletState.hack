// Generated Code Do Not Modify
namespace org\allbinary\game\midlet;

class DemoGameMidletState extends \java\lang\Object_ {
    public static bool $jci_DemoGameMidletState = false;

    public static function jclinit(): void {
        if (self::$jci_DemoGameMidletState) {
            return;
        }
        self::$jci_DemoGameMidletState = true;
    }

    public function initFields_DemoGameMidletState(): this {
        return $this;
    }
    public function jinit_DemoGameMidletState_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DemoGameMidletState();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_DemoGameMidletState(): void {
    \org\allbinary\game\midlet\DemoGameMidletState::jclinit();
}

