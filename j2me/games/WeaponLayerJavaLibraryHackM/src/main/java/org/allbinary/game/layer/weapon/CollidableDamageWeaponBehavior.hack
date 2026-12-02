// Generated Code Do Not Modify
namespace org\allbinary\game\layer\weapon;

class CollidableDamageWeaponBehavior extends \org\allbinary\game\layer\special\CollidableDestroyableDamageableBehavior {
    public bool $collided = false;
    public dynamic $collisionHelper = null;
    public static bool $jci_CollidableDamageWeaponBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_CollidableDamageWeaponBehavior) {
            return;
        }
        self::$jci_CollidableDamageWeaponBehavior = true;
    }

    public function initFields_CollidableDamageWeaponBehavior(): this {
        return $this;
    }
    public function jinit_CollidableDamageWeaponBehavior_1(bool $collidable): this {
        $this->jinit_CollidableDestroyableDamageableBehavior_1($collidable);
        $this->initFields_CollidableDamageWeaponBehavior();
        $this->setCollided_1(false);
        $this->setCollidable_1(true);
        $this->collisionHelper = \org\allbinary\game\collision\CollidableHelperFactory::getInstance_0();
        return $this;
    }
    public function init_1(dynamic $sourceLayerInterface): void {
        $this->setCollided_1(false);
        $this->collisionHelper->setOwnerLayerInterface_1($sourceLayerInterface);
    }
    public function isCollision_2(dynamic $ownerLayer, dynamic $collisionLayer): bool {
        if ($this->collisionHelper->isCollidable_1($collisionLayer)) {
            if ((!\JR::same($ownerLayer->getGroupInterface_0()->a[0], $collisionLayer->getGroupInterface_0()->a[0]))) {
                return parent::isCollision_2($ownerLayer, $collisionLayer);
            }
        }
        return false;
    }
    public function collide_2(dynamic $ownerLayer, dynamic $collisionLayer): void {
        parent::collide_2($ownerLayer, $collisionLayer);
        $this->collided = true;
    }
    public function isCollisionInterface_2(dynamic $ownerLayer, dynamic $collidableInterfaceCompositeInterface): bool {
        if ($this->collisionHelper->isCollidable_1($collidableInterfaceCompositeInterface)) {
            $layerInterface = $collidableInterfaceCompositeInterface;
            if ((!\JR::same($ownerLayer->getGroupInterface_0()->a[0], $layerInterface->getGroupInterface_0()->a[0]))) {
                if ($this->layerCollisionUtil->isCollision_2($ownerLayer, $layerInterface)) {
                    return true;
                }
            }
        }
        return false;
    }
    public function collideInterface_2(dynamic $ownerLayer, dynamic $collidableInterfaceCompositeInterface): void {
        $this->damageUtil->process_2($ownerLayer, $collidableInterfaceCompositeInterface);
        $this->collided = true;
    }
    public function getCollisionTypeWith_1(dynamic $layerInterface): dynamic {
        return \org\allbinary\game\collision\CollisionTypeFactory::getInstance_0()->COLLISION;
    }
    public function isCollided_0(): bool {
        return $this->collided;
    }
    public function setCollided_1(bool $collided): void {
        $this->collided = $collided;
    }
}

<<__DynamicallyCallable>>
function jclinit_CollidableDamageWeaponBehavior(): void {
    \org\allbinary\game\layer\weapon\CollidableDamageWeaponBehavior::jclinit();
}

