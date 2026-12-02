// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchScreenTypesFactory extends \java\lang\Object_ {
    public dynamic $FINGER = null;
    public dynamic $NOTOUCH = null;
    public dynamic $STYLUS = null;
    public dynamic $UNDEFINED = null;
    public static bool $jci_TouchScreenTypesFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TouchScreenTypesFactory) {
            return;
        }
        self::$jci_TouchScreenTypesFactory = true;
        self::$instance = (new \org\allbinary\input\motion\button\TouchScreenTypesFactory())->jinit_TouchScreenTypesFactory_0();
    }

    public function initFields_TouchScreenTypesFactory(): this {
        $this->FINGER = (new \org\allbinary\input\motion\button\TouchScreenType())->jinit_TouchScreenType_1('Finger');
        $this->NOTOUCH = (new \org\allbinary\input\motion\button\TouchScreenType())->jinit_TouchScreenType_1('No Touch');
        $this->STYLUS = (new \org\allbinary\input\motion\button\TouchScreenType())->jinit_TouchScreenType_1('Stylus');
        $this->UNDEFINED = (new \org\allbinary\input\motion\button\TouchScreenType())->jinit_TouchScreenType_1('Undefined');
        return $this;
    }

    public function jinit_TouchScreenTypesFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TouchScreenTypesFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchScreenTypesFactory(): void {
    \org\allbinary\input\motion\button\TouchScreenTypesFactory::jclinit();
}

