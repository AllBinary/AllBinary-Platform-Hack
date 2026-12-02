// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchScreenTypeFactory extends \java\lang\Object_ {
    public static bool $jci_TouchScreenTypeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TouchScreenTypeFactory) {
            return;
        }
        self::$jci_TouchScreenTypeFactory = true;
        self::$instance = (new \org\allbinary\input\motion\button\TouchScreenTypeFactory())->jinit_TouchScreenTypeFactory_0();
    }

    public function initFields_TouchScreenTypeFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TouchScreenTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TouchScreenTypeFactory();
        $touchScreenFactory = \org\allbinary\input\motion\button\TouchScreenFactory::getInstance_0();
        $touchScreenFactory->setTouch_1(false);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchScreenTypeFactory(): void {
    \org\allbinary\input\motion\button\TouchScreenTypeFactory::jclinit();
}

