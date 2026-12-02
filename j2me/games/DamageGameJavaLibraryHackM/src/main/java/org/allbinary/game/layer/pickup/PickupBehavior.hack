// Generated Code Do Not Modify
namespace org\allbinary\game\layer\pickup;

class PickupBehavior extends \java\lang\Object_ implements \org\allbinary\game\layer\pickup\PickupBehaviorInterface {
    public dynamic $logUtil = null;
    public int $countedIndex = 0;
    public dynamic $ownerLayerInterface = null;
    public static bool $jci_PickupBehavior = false;
    public static dynamic $NULL_PICKUP_BEHAVIOR = null;

    public static function jclinit(): void {
        if (self::$jci_PickupBehavior) {
            return;
        }
        self::$jci_PickupBehavior = true;
        self::$NULL_PICKUP_BEHAVIOR = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_PickupBehavior(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getNullInstance_0(): dynamic {
        if ((\JR::same(self::$NULL_PICKUP_BEHAVIOR, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$NULL_PICKUP_BEHAVIOR = (new \org\allbinary\game\layer\pickup\PickupBehavior())->jinit_PickupBehavior_2(\org\allbinary\game\layer\CollidableCompositeLayer::getNullInstance_0(), 0);
        }
        return self::$NULL_PICKUP_BEHAVIOR;
    }
    public function jinit_PickupBehavior_2(dynamic $ownerLayerInterface, int $countedIndex): this {
        $this->jinit_Object_0();
        $this->initFields_PickupBehavior();
        $this->ownerLayerInterface = $ownerLayerInterface;
        $this->countedIndex = $countedIndex;
        return $this;
    }
    public function doPickup_1(dynamic $pickupProcessorInterface): void {
        try {
            $healthInterfaceCompositeInterface = $this->ownerLayerInterface;
            if ($healthInterfaceCompositeInterface->getHealthInterface_0()->isAlive_0()) {
                $pickupProcessorInterface->process_1($this->ownerLayerInterface);
            }
        } catch (\Throwable $jxN72897) {
            $jcN72897 = \JR::caught($jxN72897);
            if (($jcN72897 is \java\lang\Exception)) {
                $e = $jcN72897;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'doPickup', $e);
            } else {
                throw $jxN72897;
            }
        }
    }
    public function doPickupLayer_1(dynamic $pickupLayerInterface): void {
        try {
            $pickedUpLayerInterfaceFactoryInterface = $pickupLayerInterface->getPickedUpLayerInterfaceFactoryInterface_0();
            $pickedUpLayerType = $pickedUpLayerInterfaceFactoryInterface->getPickedUpLayerType_0();
            $pickedUpLayerTypeFactory = \org\allbinary\game\layer\pickup\PickedUpLayerTypeFactory::getInstance_0();
            if (((((\JR::same($pickedUpLayerType, $pickedUpLayerTypeFactory->BEAM)) || (\JR::same($pickedUpLayerType, $pickedUpLayerTypeFactory->MINE))) || (\JR::same($pickedUpLayerType, $pickedUpLayerTypeFactory->PROJECTILE))) || (\JR::same($pickedUpLayerType, $pickedUpLayerTypeFactory->ENHANCEMENT)))) {
                $this->add_1($pickedUpLayerInterfaceFactoryInterface);
            } else if ((\JR::same($pickedUpLayerInterfaceFactoryInterface->getPickedUpLayerType_0(), $pickedUpLayerTypeFactory->PART))) {
                $collidableDestroyableDamageableLayer = $this->ownerLayerInterface;
                $collidableDestroyableDamageableLayer->addPart_1($pickedUpLayerInterfaceFactoryInterface);
            } else if ((\JR::same($pickedUpLayerType, $pickedUpLayerTypeFactory->NONE))) {
            } else {
                $pickupProcessorInterface = $pickedUpLayerInterfaceFactoryInterface;
                $this->doPickup_1($pickupProcessorInterface);
            }
            $pickupLayerInterface->setPickedUp_0();
        } catch (\Throwable $jxN73248) {
            $jcN73248 = \JR::caught($jxN73248);
            if (($jcN73248 is \java\lang\Exception)) {
                $e = $jcN73248;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($commonStrings->EXCEPTION, $this, 'doPickup', $e);
            } else {
                throw $jxN73248;
            }
        }
    }
    public function add_1(dynamic $countedPickedUpLayerInterfaceFactoryInterface): void {
        $partIndex = \JR::i32($countedPickedUpLayerInterfaceFactoryInterface->getId_0() + $this->countedIndex);
        $this->addAt_2($countedPickedUpLayerInterfaceFactoryInterface, $partIndex);
    }
    public function addAt_2(dynamic $countedPickedUpLayerInterfaceFactoryInterface, int $partIndex): void {
        $collidableDestroyableDamageableLayer = $this->ownerLayerInterface;
        $countedLayerInterfaceFactory = $collidableDestroyableDamageableLayer->getPartInterfaceArray_0()->a[$partIndex];
        $countedLayerInterfaceFactory->setTotal_1(\JR::i32($countedLayerInterfaceFactory->getTotal_0() + $countedPickedUpLayerInterfaceFactoryInterface->getTotal_0()));
    }
    public function getFirstAvailableCountedLayerInterfaceFactory_1(dynamic $pickedUpLayerTypeArray): dynamic {
        $collidableDestroyableDamageableLayer = $this->ownerLayerInterface;
        $partInterfaceArray = $collidableDestroyableDamageableLayer->getPartInterfaceArray_0();
        $size = \JR::alen($partInterfaceArray);
        $nextCountedLayerInterfaceFactory = \JR::nul();
        $countedPickedUpLayerInterfaceFactory = \JR::nul();
        $index = $this->countedIndex;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $nextCountedLayerInterfaceFactory = $collidableDestroyableDamageableLayer->getPartInterfaceArray_0()->a[$index];
            $countedPickedUpLayerInterfaceFactory = $nextCountedLayerInterfaceFactory->getCountedPickedUpLayerInterfaceFactory_0();
            $index2 = \JR::alen($pickedUpLayerTypeArray);
            for (; (\JR::preIncI(inout $index2, -1, 'INT') >= 0); ) {
                if ((\JR::same($countedPickedUpLayerInterfaceFactory->getPickedUpLayerType_0(), $pickedUpLayerTypeArray->a[$index2]))) {
                    if (($nextCountedLayerInterfaceFactory->getTotal_0() > 0)) {
                        return $nextCountedLayerInterfaceFactory;
                    }
                }
            }
        }
        return \org\allbinary\game\part\CountedLayerInterfaceFactoryPart::$NULL_COUNTED_LAYER_INTERFACE_FACTORY;
    }
    public function getCountedLayerInterfaceFactoryForSlot_1(int $slotIndex): dynamic {
        $currentSlot = 0;
        $collidableDestroyableDamageableLayer = $this->ownerLayerInterface;
        $partInterfaceArray = $collidableDestroyableDamageableLayer->getPartInterfaceArray_0();
        $size = \JR::alen($partInterfaceArray);
        $nextCountedLayerInterfaceFactory = \JR::nul();
        $index = $this->countedIndex;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $nextCountedLayerInterfaceFactory = $collidableDestroyableDamageableLayer->getPartInterfaceArray_0()->a[$index];
            if (($nextCountedLayerInterfaceFactory->getTotal_0() > 0)) {
                if (($currentSlot == $slotIndex)) {
                    return $nextCountedLayerInterfaceFactory;
                } else {
                    $currentSlot = \JR::i32($currentSlot + 1);
                }
            }
        }
        return \org\allbinary\game\part\CountedLayerInterfaceFactoryPart::$NULL_COUNTED_LAYER_INTERFACE_FACTORY;
    }
    public function getCountedIndex_0(): int {
        return $this->countedIndex;
    }
}

<<__DynamicallyCallable>>
function jclinit_PickupBehavior(): void {
    \org\allbinary\game\layer\pickup\PickupBehavior::jclinit();
}

