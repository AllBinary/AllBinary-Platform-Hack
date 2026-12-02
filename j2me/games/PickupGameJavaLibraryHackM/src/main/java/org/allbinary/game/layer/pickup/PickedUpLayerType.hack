// Generated Code Do Not Modify
namespace org\allbinary\game\layer\pickup;

class PickedUpLayerType extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_PickedUpLayerType = false;

    public static function jclinit(): void {
        if (self::$jci_PickedUpLayerType) {
            return;
        }
        self::$jci_PickedUpLayerType = true;
    }

    public function initFields_PickedUpLayerType(): this {
        return $this;
    }
    public function jinit_PickedUpLayerType_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_PickedUpLayerType();
        $this->name = $name;
        return $this;
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_PickedUpLayerType(): void {
    \org\allbinary\game\layer\pickup\PickedUpLayerType::jclinit();
}

