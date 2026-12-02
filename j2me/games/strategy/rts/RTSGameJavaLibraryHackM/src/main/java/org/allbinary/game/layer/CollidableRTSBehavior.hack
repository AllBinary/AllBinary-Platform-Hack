// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class CollidableRTSBehavior extends \org\allbinary\game\layer\special\CollidableDestroyableDamageableBehavior {
    public static bool $jci_CollidableRTSBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_CollidableRTSBehavior) {
            return;
        }
        self::$jci_CollidableRTSBehavior = true;
    }

    public function initFields_CollidableRTSBehavior(): this {
        return $this;
    }
    public function jinit_CollidableRTSBehavior_1(bool $collidable): this {
        $this->jinit_CollidableDestroyableDamageableBehavior_1($collidable);
        $this->initFields_CollidableRTSBehavior();
        return $this;
    }
    public function isCollision_2(dynamic $ownerLayer, dynamic $collidableInterfaceCompositeInterface): bool {
        $collisionTypeFactory = \org\allbinary\game\collision\CollisionTypeFactory::getInstance_0();
        $collisionType = $collidableInterfaceCompositeInterface->getCollidableInferface_0()->getCollisionTypeWith_1($ownerLayer);
        if ((\JR::same($collisionType, $collisionTypeFactory->PICKUP))) {
        } else if ((\JR::same($collisionType, $collisionTypeFactory->COLLISION))) {
            return parent::isCollision_2($ownerLayer, $collidableInterfaceCompositeInterface);
        } else {
            if ((((($collidableInterfaceCompositeInterface->getX2_0() <= $ownerLayer->getXP_0()) || ($collidableInterfaceCompositeInterface->getY2_0() <= $ownerLayer->getYP_0())) || ($collidableInterfaceCompositeInterface->getYP_0() >= $ownerLayer->getY2_0())) || ($collidableInterfaceCompositeInterface->getXP_0() >= $ownerLayer->getX2_0()))) {
                return false;
            } else {
                return true;
            }
        }
        return false;
    }
    public function collide_2(dynamic $ownerLayer, dynamic $collidableInterfaceCompositeInterface): void {
        $collisionTypeFactory = \org\allbinary\game\collision\CollisionTypeFactory::getInstance_0();
        $collisionType = $collidableInterfaceCompositeInterface->getCollidableInferface_0()->getCollisionTypeWith_1($ownerLayer);
        if ((\JR::same($collisionType, $collisionTypeFactory->PICKUP))) {
        } else if ((\JR::same($collisionType, $collisionTypeFactory->COLLISION))) {
            parent::collide_2($ownerLayer, $collidableInterfaceCompositeInterface);
        } else {
            $this->collideNone_2($ownerLayer, $collidableInterfaceCompositeInterface);
        }
    }
    public function collideNone_2(dynamic $ownerLayer, dynamic $collidableInterface): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_CollidableRTSBehavior(): void {
    \org\allbinary\game\layer\CollidableRTSBehavior::jclinit();
}

