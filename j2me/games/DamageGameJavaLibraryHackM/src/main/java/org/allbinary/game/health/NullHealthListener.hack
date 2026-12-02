// Generated Code Do Not Modify
namespace org\allbinary\game\health;

class NullHealthListener extends \java\lang\Object_ implements \org\allbinary\game\health\HealthListenerInterface {
    public static bool $jci_NullHealthListener = false;
    public static dynamic $NULL_HEALTH_LISTENER = null;

    public static function jclinit(): void {
        if (self::$jci_NullHealthListener) {
            return;
        }
        self::$jci_NullHealthListener = true;
        self::$NULL_HEALTH_LISTENER = (new \org\allbinary\game\health\NullHealthListener())->jinit_NullHealthListener_0();
    }

    public function initFields_NullHealthListener(): this {
        return $this;
    }

    public function jinit_NullHealthListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullHealthListener();
        return $this;
    }
    public function onHealthChange_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullHealthListener(): void {
    \org\allbinary\game\health\NullHealthListener::jclinit();
}

