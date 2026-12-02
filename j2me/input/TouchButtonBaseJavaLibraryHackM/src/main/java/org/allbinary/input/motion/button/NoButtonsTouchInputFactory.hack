// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class NoButtonsTouchInputFactory extends \java\lang\Object_ {
    public static bool $jci_NoButtonsTouchInputFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NoButtonsTouchInputFactory) {
            return;
        }
        self::$jci_NoButtonsTouchInputFactory = true;
        self::$instance = (new \org\allbinary\input\motion\button\BaseTouchInput())->jinit_BaseTouchInput_0();
    }

    public function initFields_NoButtonsTouchInputFactory(): this {
        return $this;
    }

    public function jinit_NoButtonsTouchInputFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NoButtonsTouchInputFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoButtonsTouchInputFactory(): void {
    \org\allbinary\input\motion\button\NoButtonsTouchInputFactory::jclinit();
}

