// Generated Code Do Not Modify
namespace org\allbinary\game;

class NullIntermissionEnableListener extends \java\lang\Object_ implements \org\allbinary\game\IntermissionEnableListenerInterface {
    public static bool $jci_NullIntermissionEnableListener = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_NullIntermissionEnableListener) {
            return;
        }
        self::$jci_NullIntermissionEnableListener = true;
        self::$SINGLETON = (new \org\allbinary\game\NullIntermissionEnableListener())->jinit_NullIntermissionEnableListener_0();
    }

    public function initFields_NullIntermissionEnableListener(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_NullIntermissionEnableListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullIntermissionEnableListener();
        return $this;
    }
    public function notifyIntermission_1(bool $enable): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullIntermissionEnableListener(): void {
    \org\allbinary\game\NullIntermissionEnableListener::jclinit();
}

