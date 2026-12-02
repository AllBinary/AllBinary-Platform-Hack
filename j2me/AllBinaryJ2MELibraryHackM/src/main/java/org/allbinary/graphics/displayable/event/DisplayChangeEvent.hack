// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable\event;

class DisplayChangeEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public static bool $jci_DisplayChangeEvent = false;

    public static function jclinit(): void {
        if (self::$jci_DisplayChangeEvent) {
            return;
        }
        self::$jci_DisplayChangeEvent = true;
    }

    public function initFields_DisplayChangeEvent(): this {
        return $this;
    }
    public function jinit_DisplayChangeEvent_1(dynamic $anyType): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_DisplayChangeEvent();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_DisplayChangeEvent(): void {
    \org\allbinary\graphics\displayable\event\DisplayChangeEvent::jclinit();
}

