// Generated Code Do Not Modify
namespace org\allbinary\game\layer\pickup;

class PickupLayerCircularStaticPool extends \org\allbinary\layer\AllBinaryLayerCircularPool {
    public static bool $jci_PickupLayerCircularStaticPool = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_PickupLayerCircularStaticPool) {
            return;
        }
        self::$jci_PickupLayerCircularStaticPool = true;
        self::$SINGLETON = (new \org\allbinary\game\layer\pickup\PickupLayerCircularStaticPool())->jinit_PickupLayerCircularStaticPool_0();
    }

    public function initFields_PickupLayerCircularStaticPool(): this {
        return $this;
    }
    public function jinit_PickupLayerCircularStaticPool_0(): this {
        $this->jinit_AllBinaryLayerCircularPool_0();
        $this->initFields_PickupLayerCircularStaticPool();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function getInstanceXYZ_4(dynamic $pickedUpLayerInterfaceFactoryInterface, int $x, int $y, int $z): dynamic {
        $pickupLayer = $this->getNextInstance_0();
        $pickupLayer->initXYZ_3($x, $y, $z);
        $pickupLayer->init_2($pickedUpLayerInterfaceFactoryInterface, $pickedUpLayerInterfaceFactoryInterface->getAnimationInterface_0());
        return $pickupLayer;
    }
}

<<__DynamicallyCallable>>
function jclinit_PickupLayerCircularStaticPool(): void {
    \org\allbinary\game\layer\pickup\PickupLayerCircularStaticPool::jclinit();
}

