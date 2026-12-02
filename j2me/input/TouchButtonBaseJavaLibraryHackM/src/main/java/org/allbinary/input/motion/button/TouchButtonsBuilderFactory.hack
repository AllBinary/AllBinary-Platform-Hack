// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonsBuilderFactory extends \java\lang\Object_ {
    public static bool $jci_TouchButtonsBuilderFactory = false;
    public static dynamic $NO_TOUCH_BUTTON_BUILDER_FACTORY = null;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonsBuilderFactory) {
            return;
        }
        self::$jci_TouchButtonsBuilderFactory = true;
        self::$NO_TOUCH_BUTTON_BUILDER_FACTORY = (new \org\allbinary\input\motion\button\TouchButtonsBuilderFactory())->jinit_TouchButtonsBuilderFactory_0();
    }

    public function initFields_TouchButtonsBuilderFactory(): this {
        return $this;
    }

    public function jinit_TouchButtonsBuilderFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TouchButtonsBuilderFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return \org\allbinary\input\motion\button\NoButtonsTouchInputFactory::getInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonsBuilderFactory(): void {
    \org\allbinary\input\motion\button\TouchButtonsBuilderFactory::jclinit();
}

