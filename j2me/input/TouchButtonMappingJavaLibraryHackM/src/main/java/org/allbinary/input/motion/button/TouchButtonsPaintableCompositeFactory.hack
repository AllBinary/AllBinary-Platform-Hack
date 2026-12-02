// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonsPaintableCompositeFactory extends \java\lang\Object_ {
    public static bool $jci_TouchButtonsPaintableCompositeFactory = false;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonsPaintableCompositeFactory) {
            return;
        }
        self::$jci_TouchButtonsPaintableCompositeFactory = true;
    }

    public function initFields_TouchButtonsPaintableCompositeFactory(): this {
        return $this;
    }

    public function jinit_TouchButtonsPaintableCompositeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TouchButtonsPaintableCompositeFactory();
        return $this;
    }
    public static function getInstance_2(dynamic $inputMappingInterface, dynamic $basicColor): dynamic {
        return (new \org\allbinary\input\motion\button\TouchButtonsPaintableComposite())->jinit_TouchButtonsPaintableComposite_2($inputMappingInterface, $basicColor);
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonsPaintableCompositeFactory(): void {
    \org\allbinary\input\motion\button\TouchButtonsPaintableCompositeFactory::jclinit();
}

