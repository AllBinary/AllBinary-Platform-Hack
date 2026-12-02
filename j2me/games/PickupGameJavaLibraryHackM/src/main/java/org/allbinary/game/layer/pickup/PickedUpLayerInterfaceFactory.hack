// Generated Code Do Not Modify
namespace org\allbinary\game\layer\pickup;

class PickedUpLayerInterfaceFactory extends \org\allbinary\game\layer\pickup\PickedUpLayerInterfaceFactoryBase {
    public dynamic $pickedUpLayerType = null;
    public dynamic $iconLayer = null;
    public dynamic $animationInterface = null;
    public static bool $jci_PickedUpLayerInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PickedUpLayerInterfaceFactory) {
            return;
        }
        self::$jci_PickedUpLayerInterfaceFactory = true;
    }

    public function initFields_PickedUpLayerInterfaceFactory(): this {
        return $this;
    }
    public function jinit_PickedUpLayerInterfaceFactory_3(dynamic $pickeUpLayerType, dynamic $iconLayer, dynamic $animationInterface): this {
        $this->jinit_PickedUpLayerInterfaceFactoryBase_0();
        $this->initFields_PickedUpLayerInterfaceFactory();
        $this->pickedUpLayerType = $pickeUpLayerType;
        $this->animationInterface = $animationInterface;
        $this->iconLayer = $iconLayer;
        return $this;
    }
    public function getIconLayer_0(): dynamic {
        return $this->iconLayer;
    }
    public function getAnimationInterface_0(): dynamic {
        return $this->animationInterface;
    }
    public function getPickedUpLayerType_0(): dynamic {
        return $this->pickedUpLayerType;
    }
}

<<__DynamicallyCallable>>
function jclinit_PickedUpLayerInterfaceFactory(): void {
    \org\allbinary\game\layer\pickup\PickedUpLayerInterfaceFactory::jclinit();
}

