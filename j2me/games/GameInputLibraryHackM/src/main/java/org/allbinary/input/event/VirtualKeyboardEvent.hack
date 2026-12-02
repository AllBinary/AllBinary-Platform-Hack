// Generated Code Do Not Modify
namespace org\allbinary\input\event;

class VirtualKeyboardEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public static bool $jci_VirtualKeyboardEvent = false;

    public static function jclinit(): void {
        if (self::$jci_VirtualKeyboardEvent) {
            return;
        }
        self::$jci_VirtualKeyboardEvent = true;
    }

    public function initFields_VirtualKeyboardEvent(): this {
        return $this;
    }
    public function jinit_VirtualKeyboardEvent_1(dynamic $anyType): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_VirtualKeyboardEvent();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_VirtualKeyboardEvent(): void {
    \org\allbinary\input\event\VirtualKeyboardEvent::jclinit();
}

