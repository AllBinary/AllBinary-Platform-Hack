// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonsPaintableFactory extends \java\lang\Object_ {
    public static bool $jci_TouchButtonsPaintableFactory = false;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonsPaintableFactory) {
            return;
        }
        self::$jci_TouchButtonsPaintableFactory = true;
    }

    public function initFields_TouchButtonsPaintableFactory(): this {
        return $this;
    }

    public function jinit_TouchButtonsPaintableFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TouchButtonsPaintableFactory();
        return $this;
    }
    public static function getInstance_1(dynamic $basicColor): dynamic {
        return (new \org\allbinary\input\motion\button\TouchButtonsPaintable())->jinit_TouchButtonsPaintable_1($basicColor);
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonsPaintableFactory(): void {
    \org\allbinary\input\motion\button\TouchButtonsPaintableFactory::jclinit();
}

