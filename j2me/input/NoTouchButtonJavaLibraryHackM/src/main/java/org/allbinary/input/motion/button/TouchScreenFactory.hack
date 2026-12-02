// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchScreenFactory extends \java\lang\Object_ {
    public bool $multiTouch = false;
    public bool $touch = false;
    public dynamic $touchScreenType = null;
    public static bool $jci_TouchScreenFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_TouchScreenFactory) {
            return;
        }
        self::$jci_TouchScreenFactory = true;
        self::$SINGLETON = (new \org\allbinary\input\motion\button\TouchScreenFactory())->jinit_TouchScreenFactory_0();
    }

    public function initFields_TouchScreenFactory(): this {
        $this->touchScreenType = \org\allbinary\input\motion\button\TouchScreenTypesFactory::getInstance_0()->NOTOUCH;
        return $this;
    }
    public function jinit_TouchScreenFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TouchScreenFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function isMultiTouch_0(): bool {
        return $this->multiTouch;
    }
    public function setTouch_1(bool $touch): void {
    }
    public function isTouch_0(): bool {
        return $this->touch;
    }
    public function getTouchScreenType_0(): dynamic {
        return $this->touchScreenType;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchScreenFactory(): void {
    \org\allbinary\input\motion\button\TouchScreenFactory::jclinit();
}

