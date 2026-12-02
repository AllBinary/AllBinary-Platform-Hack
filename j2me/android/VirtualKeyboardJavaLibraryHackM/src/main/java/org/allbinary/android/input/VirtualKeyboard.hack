// Generated Code Do Not Modify
namespace org\allbinary\android\input;

class VirtualKeyboard extends \java\lang\Object_ {
    public static bool $jci_VirtualKeyboard = false;
    public static dynamic $NULL_VIRTUAL_KEYBOARD = null;

    public static function jclinit(): void {
        if (self::$jci_VirtualKeyboard) {
            return;
        }
        self::$jci_VirtualKeyboard = true;
        self::$NULL_VIRTUAL_KEYBOARD = (new \org\allbinary\android\input\VirtualKeyboard())->jinit_VirtualKeyboard_0();
    }

    public function initFields_VirtualKeyboard(): this {
        return $this;
    }

    public function jinit_VirtualKeyboard_0(): this {
        $this->jinit_Object_0();
        $this->initFields_VirtualKeyboard();
        return $this;
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onVirtualKeyboardEvent_1(dynamic $virtualKeyboardEvent): void {
    }
    public function forceHide_0(): void {
    }
    public function hide_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_VirtualKeyboard(): void {
    \org\allbinary\android\input\VirtualKeyboard::jclinit();
}

