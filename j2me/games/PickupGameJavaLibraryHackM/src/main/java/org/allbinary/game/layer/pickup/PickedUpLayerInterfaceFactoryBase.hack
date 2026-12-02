// Generated Code Do Not Modify
namespace org\allbinary\game\layer\pickup;

class PickedUpLayerInterfaceFactoryBase extends \java\lang\Object_ implements \org\allbinary\game\layer\pickup\PickedUpLayerInterfaceFactoryInterface {
    public static bool $jci_PickedUpLayerInterfaceFactoryBase = false;
    public static dynamic $NULL_PICKED_UP_LAYER_FACTORY_BASE = null;

    public static function jclinit(): void {
        if (self::$jci_PickedUpLayerInterfaceFactoryBase) {
            return;
        }
        self::$jci_PickedUpLayerInterfaceFactoryBase = true;
        self::$NULL_PICKED_UP_LAYER_FACTORY_BASE = (new \org\allbinary\game\layer\pickup\PickedUpLayerInterfaceFactoryBase())->jinit_PickedUpLayerInterfaceFactoryBase_0();
    }

    public function initFields_PickedUpLayerInterfaceFactoryBase(): this {
        return $this;
    }

    public function jinit_PickedUpLayerInterfaceFactoryBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PickedUpLayerInterfaceFactoryBase();
        return $this;
    }
    public function getIconLayer_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getAnimationInterface_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getPickedUpLayerType_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_PickedUpLayerInterfaceFactoryBase(): void {
    \org\allbinary\game\layer\pickup\PickedUpLayerInterfaceFactoryBase::jclinit();
}

