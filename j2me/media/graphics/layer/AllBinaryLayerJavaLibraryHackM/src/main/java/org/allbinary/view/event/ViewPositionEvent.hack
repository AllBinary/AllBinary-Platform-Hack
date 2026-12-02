// Generated Code Do Not Modify
namespace org\allbinary\view\event;

class ViewPositionEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public static bool $jci_ViewPositionEvent = false;

    public static function jclinit(): void {
        if (self::$jci_ViewPositionEvent) {
            return;
        }
        self::$jci_ViewPositionEvent = true;
    }

    public function initFields_ViewPositionEvent(): this {
        return $this;
    }
    public function jinit_ViewPositionEvent_1(dynamic $anyType): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_ViewPositionEvent();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ViewPositionEvent(): void {
    \org\allbinary\view\event\ViewPositionEvent::jclinit();
}

