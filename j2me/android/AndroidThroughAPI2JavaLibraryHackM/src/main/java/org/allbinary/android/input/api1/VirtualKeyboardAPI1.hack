// Generated Code Do Not Modify
namespace org\allbinary\android\input\api1;

class VirtualKeyboardAPI1 extends \org\allbinary\android\input\VirtualKeyboard implements \org\allbinary\input\event\VirtualKeyboardEventListenerInterface {
    public static bool $jci_VirtualKeyboardAPI1 = false;
    public static int $MIN_API = 1;
    public static int $MAX_API = 2;

    public static function jclinit(): void {
        if (self::$jci_VirtualKeyboardAPI1) {
            return;
        }
        self::$jci_VirtualKeyboardAPI1 = true;
    }

    public function initFields_VirtualKeyboardAPI1(): this {
        return $this;
    }
    public function jinit_VirtualKeyboardAPI1_1(dynamic $activity): this {
        $this->jinit_VirtualKeyboard_0();
        $this->initFields_VirtualKeyboardAPI1();
        return $this;
    }
    public function onVirtualKeyboardEvent_1(dynamic $virtualKeyboardEvent): void {
        parent::onVirtualKeyboardEvent_1($virtualKeyboardEvent);
    }
    public function onEvent_1(dynamic $eventObject): void {
        parent::onEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_VirtualKeyboardAPI1(): void {
    \org\allbinary\android\input\api1\VirtualKeyboardAPI1::jclinit();
}

