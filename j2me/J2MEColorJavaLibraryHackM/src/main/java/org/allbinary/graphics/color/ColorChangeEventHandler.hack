// Generated Code Do Not Modify
namespace org\allbinary\graphics\color;

class ColorChangeEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_ColorChangeEventHandler = false;
    public static dynamic $eventHandler = null;

    public static function jclinit(): void {
        if (self::$jci_ColorChangeEventHandler) {
            return;
        }
        self::$jci_ColorChangeEventHandler = true;
        self::$eventHandler = (new \org\allbinary\graphics\color\ColorChangeEventHandler())->jinit_ColorChangeEventHandler_0();
    }

    public function initFields_ColorChangeEventHandler(): this {
        return $this;
    }
    public function jinit_ColorChangeEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_ColorChangeEventHandler();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$eventHandler;
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorChangeEventHandler(): void {
    \org\allbinary\graphics\color\ColorChangeEventHandler::jclinit();
}

