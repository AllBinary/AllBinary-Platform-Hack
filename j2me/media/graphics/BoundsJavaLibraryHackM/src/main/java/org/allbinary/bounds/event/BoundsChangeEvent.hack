// Generated Code Do Not Modify
namespace org\allbinary\bounds\event;

class BoundsChangeEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public static bool $jci_BoundsChangeEvent = false;

    public static function jclinit(): void {
        if (self::$jci_BoundsChangeEvent) {
            return;
        }
        self::$jci_BoundsChangeEvent = true;
    }

    public function initFields_BoundsChangeEvent(): this {
        return $this;
    }
    public function jinit_BoundsChangeEvent_1(dynamic $rectangle): this {
        $this->jinit_AllBinaryEventObject_1($rectangle);
        $this->initFields_BoundsChangeEvent();
        return $this;
    }
    public function getRectangle_0(): dynamic {
        return $this->getSource_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_BoundsChangeEvent(): void {
    \org\allbinary\bounds\event\BoundsChangeEvent::jclinit();
}

