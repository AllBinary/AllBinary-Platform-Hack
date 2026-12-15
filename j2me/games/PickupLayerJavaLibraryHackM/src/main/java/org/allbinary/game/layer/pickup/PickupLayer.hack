// Generated Code Do Not Modify
namespace org\allbinary\game\layer\pickup;

class PickupLayer extends \org\allbinary\game\multiplayer\layer\MultiPlayerGameLayer implements \org\allbinary\game\layer\pickup\PickedUpLayerInterface, \org\allbinary\game\layer\pickup\PickupableInterface {
    public dynamic $pickedUpLayerInterfaceFactoryInterface = null;
    public bool $destroyed = false;
    public dynamic $animationInterface = null;
    public static bool $jci_PickupLayer = false;

    public static function jclinit(): void {
        if (self::$jci_PickupLayer) {
            return;
        }
        self::$jci_PickupLayer = true;
    }

    public function initFields_PickupLayer(): this {
        $this->pickedUpLayerInterfaceFactoryInterface = \org\allbinary\game\layer\pickup\CountedPickedUpLayerInterfaceFactory::$NULL_COUNTED_PICKUP_LAYER_FACTORY;
        $this->animationInterface = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
        return $this;
    }
    public function jinit_PickupLayer_7(dynamic $name, dynamic $remoteInfo, int $total, dynamic $pickedUpLayerInterfaceFactoryInterface, dynamic $animationInterface, dynamic $rectangle, dynamic $viewPosition): this {
        $this->jinit_MultiPlayerGameLayer_5($remoteInfo, \org\allbinary\game\identification\BasicGroupFactory::getInstance_0()->NONE_ARRAY, $name, $rectangle, $viewPosition);
        $this->initFields_PickupLayer();
        $this->setCollidableInferface_1(\org\allbinary\game\collision\CollidableAlwaysPickupNeverCollideBehaviorFactory::getInstance_0()->createBehavior_0());
        $this->setLayerWidth_1(10);
        $this->setLayerHeight_1(10);
        $this->init_2($pickedUpLayerInterfaceFactoryInterface, $animationInterface);
        return $this;
    }
    public function init_2(dynamic $pickedUpLayerInterfaceFactoryInterface, dynamic $animationInterface): void {
        $this->pickedUpLayerInterfaceFactoryInterface = $pickedUpLayerInterfaceFactoryInterface;
        $this->animationInterface = $animationInterface;
        $this->setDestroyed_1(false);
    }
    public function initXYZ_3(int $x, int $y, int $z): void {
        $this->setPosition_3($x, $y, $z);
    }
    public function paint_1(dynamic $graphics): void {
        $viewPosition = $this->getViewPosition_0();
        $viewX = $viewPosition->getX_0();
        $viewY = $viewPosition->getY_0();
        $this->animationInterface->paintXY_3($graphics, $viewX, $viewY);
    }
    public function paintThreed_1(dynamic $graphics): void {
        $viewPosition = $this->getViewPosition_0();
        $viewX = $viewPosition->getX_0();
        $viewY = $viewPosition->getY_0();
        $this->animationInterface->paintThreedXYZ_4($graphics, $viewX, $viewY, 3);
    }
    public function getPickedUpLayerInterfaceFactoryInterface_0(): dynamic {
        return $this->pickedUpLayerInterfaceFactoryInterface;
    }
    public function setPickedUp_0(): void {
        $this->setDestroyed_1(true);
    }
    public function isDestroyed_0(): bool {
        return $this->destroyed;
    }
    public function setDestroyed_1(bool $destroyed): void {
        $this->destroyed = $destroyed;
        if ($this->isDestroyed_0()) {
            \org\allbinary\game\combat\destroy\DestroyedLayerProcessor::getInstance_0()->add_1($this);
        }
    }
    public function damage_2(int $damage, int $damageType): void {
    }
    public function getDamage_1(int $damageType): int {
        return 0;
    }
    public function set_1_GL(dynamic $gl): void {
        $openGLSurfaceChangedInterface = $this->animationInterface;
        $openGLSurfaceChangedInterface->set_1($gl);
    }
    public function set_1_CombatProperties(dynamic $a1): void {
        (new \ReflectionMethod(parent::class, 'set_1_CombatProperties'))->invoke($this, $a1);
    }
    public function set_1_CombatUpdatePlayer(dynamic $a1): void {
        (new \ReflectionMethod(parent::class, 'set_1_CombatUpdatePlayer'))->invoke($this, $a1);
    }
    public function set_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'CombatProperties') || $a1 === null)) {
            $this->set_1_CombatProperties($a1); return;
        }
        if ((\JR::isA($a1, 'CombatUpdatePlayer') || $a1 === null)) {
            $this->set_1_CombatUpdatePlayer($a1); return;
        }
        $this->set_1_GL($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_PickupLayer(): void {
    \org\allbinary\game\layer\pickup\PickupLayer::jclinit();
}

