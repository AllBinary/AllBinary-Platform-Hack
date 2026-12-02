// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item;

class ABStringComponent extends \java\lang\Object_ {
    public static bool $jci_ABStringComponent = false;
    public static dynamic $NULL_STRING_COMPONENT = null;

    public static function jclinit(): void {
        if (self::$jci_ABStringComponent) {
            return;
        }
        self::$jci_ABStringComponent = true;
        self::$NULL_STRING_COMPONENT = (new \org\allbinary\graphics\form\item\ABStringComponent())->jinit_ABStringComponent_2(\org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLACK, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE);
    }

    public function initFields_ABStringComponent(): this {
        return $this;
    }
    public function getBackgroundBasicColor_0(): dynamic {
        return \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE;
    }
    public function jinit_ABStringComponent_2(dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_Object_0();
        $this->initFields_ABStringComponent();
        return $this;
    }
    public function getForegroundBasicColor_0(): dynamic {
        return \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE;
    }
    public function setForegroundBasicColor_1(dynamic $foregroundBasicColor): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ABStringComponent(): void {
    \org\allbinary\graphics\form\item\ABStringComponent::jclinit();
}

