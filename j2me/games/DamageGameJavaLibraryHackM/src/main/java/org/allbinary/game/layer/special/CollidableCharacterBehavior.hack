// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class CollidableCharacterBehavior extends \org\allbinary\game\layer\special\CollidableDestroyableDamageableBehavior {
    public static bool $jci_CollidableCharacterBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_CollidableCharacterBehavior) {
            return;
        }
        self::$jci_CollidableCharacterBehavior = true;
    }

    public function initFields_CollidableCharacterBehavior(): this {
        return $this;
    }
    public function jinit_CollidableCharacterBehavior_1(bool $collidable): this {
        $this->jinit_CollidableDestroyableDamageableBehavior_1($collidable);
        $this->initFields_CollidableCharacterBehavior();
        return $this;
    }
    public function collide_2(dynamic $ownerLayer, dynamic $collidableInterfaceCompositeInterface): void {
        $collisionTypeFactory = \org\allbinary\game\collision\CollisionTypeFactory::getInstance_0();
        $collisionType = $collidableInterfaceCompositeInterface->getCollidableInferface_0()->getCollisionTypeWith_1($ownerLayer);
        if ((\JR::same($collisionType, $collisionTypeFactory->PICKUP))) {
            $collidableDestroyableDamageableLayer = $ownerLayer;
            $collidableDestroyableDamageableLayer->getPickupBehavior_0()->doPickupLayer_1($collidableInterfaceCompositeInterface);
        } else {
            parent::collide_2($ownerLayer, $collidableInterfaceCompositeInterface);
        }
    }
    public function collideInterface_2(dynamic $ownerLayer, dynamic $collidableInterfaceCompositeInterface): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2($this->commonStrings->NOT_IMPLEMENTED, $this);
    }
}

<<__DynamicallyCallable>>
function jclinit_CollidableCharacterBehavior(): void {
    \org\allbinary\game\layer\special\CollidableCharacterBehavior::jclinit();
}

