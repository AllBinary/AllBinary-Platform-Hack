// Generated Code Do Not Modify
namespace org\allbinary\graphics\color;

class ColorChangeEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $basicColor = null;
    public static bool $jci_ColorChangeEvent = false;

    public static function jclinit(): void {
        if (self::$jci_ColorChangeEvent) {
            return;
        }
        self::$jci_ColorChangeEvent = true;
    }

    public function initFields_ColorChangeEvent(): this {
        $this->basicColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE;
        return $this;
    }
    public function jinit_ColorChangeEvent_1(dynamic $anyType): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_ColorChangeEvent();
        return $this;
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $this->basicColor = $basicColor;
    }
    public function getBasicColorP_0(): dynamic {
        return $this->basicColor;
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorChangeEvent(): void {
    \org\allbinary\graphics\color\ColorChangeEvent::jclinit();
}

