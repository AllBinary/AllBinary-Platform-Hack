// Generated Code Do Not Modify
namespace org\allbinary\game\midlet;

class DemoGameMidletStateFactory extends \java\lang\Object_ {
    public dynamic $NONE = null;
    public dynamic $START_DEMO = null;
    public dynamic $START_GAME = null;
    public dynamic $START_INPUT_MAPPING = null;
    public static bool $jci_DemoGameMidletStateFactory = false;
    public static dynamic $STATE = null;

    public static function jclinit(): void {
        if (self::$jci_DemoGameMidletStateFactory) {
            return;
        }
        self::$jci_DemoGameMidletStateFactory = true;
        self::$STATE = (new \org\allbinary\game\midlet\DemoGameMidletStateFactory())->jinit_DemoGameMidletStateFactory_0();
    }

    public function initFields_DemoGameMidletStateFactory(): this {
        $this->NONE = (new \org\allbinary\game\midlet\DemoGameMidletState())->jinit_DemoGameMidletState_0();
        $this->START_DEMO = (new \org\allbinary\game\midlet\DemoGameMidletState())->jinit_DemoGameMidletState_0();
        $this->START_GAME = (new \org\allbinary\game\midlet\DemoGameMidletState())->jinit_DemoGameMidletState_0();
        $this->START_INPUT_MAPPING = (new \org\allbinary\game\midlet\DemoGameMidletState())->jinit_DemoGameMidletState_0();
        return $this;
    }
    public function jinit_DemoGameMidletStateFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DemoGameMidletStateFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$STATE;
    }
}

<<__DynamicallyCallable>>
function jclinit_DemoGameMidletStateFactory(): void {
    \org\allbinary\game\midlet\DemoGameMidletStateFactory::jclinit();
}

