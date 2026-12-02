// Generated Code Do Not Modify
namespace org\allbinary\logic\util\event;

class NullEventListener extends \java\lang\Object_ implements \org\allbinary\logic\util\event\EventListenerInterface {
    public static bool $jci_NullEventListener = false;
    public static dynamic $NULL_EVENT_LISTENER = null;

    public static function jclinit(): void {
        if (self::$jci_NullEventListener) {
            return;
        }
        self::$jci_NullEventListener = true;
        self::$NULL_EVENT_LISTENER = (new \org\allbinary\logic\util\event\NullEventListener())->jinit_NullEventListener_0();
    }

    public function initFields_NullEventListener(): this {
        return $this;
    }

    public function jinit_NullEventListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullEventListener();
        return $this;
    }
    public function onEvent_1(dynamic $eventObject): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullEventListener(): void {
    \org\allbinary\logic\util\event\NullEventListener::jclinit();
}

