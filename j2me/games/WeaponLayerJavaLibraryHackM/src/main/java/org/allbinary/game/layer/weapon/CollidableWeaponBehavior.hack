// Generated Code Do Not Modify
namespace org\allbinary\game\layer\weapon;

class CollidableWeaponBehavior extends \org\allbinary\game\layer\special\CollidableDestroyableDamageableBehavior {
    public bool $collided = false;
    public dynamic $collisionHelper = null;
    public static bool $jci_CollidableWeaponBehavior = false;
    public static dynamic $NULL_COLLIDABLE_WEAPON_BEHAVIOR = null;

    public static function jclinit(): void {
        if (self::$jci_CollidableWeaponBehavior) {
            return;
        }
        self::$jci_CollidableWeaponBehavior = true;
        self::$NULL_COLLIDABLE_WEAPON_BEHAVIOR = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_CollidableWeaponBehavior(): this {
        return $this;
    }
    public static function getNullInstance_0(): dynamic {
        if ((\JR::same(self::$NULL_COLLIDABLE_WEAPON_BEHAVIOR, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$NULL_COLLIDABLE_WEAPON_BEHAVIOR = (new \org\allbinary\game\layer\weapon\CollidableWeaponBehavior())->jinit_CollidableWeaponBehavior_1(false);
        }
        return self::$NULL_COLLIDABLE_WEAPON_BEHAVIOR;
    }
    public function jinit_CollidableWeaponBehavior_1(bool $collidable): this {
        $this->jinit_CollidableDestroyableDamageableBehavior_1($collidable);
        $this->initFields_CollidableWeaponBehavior();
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
        $ownerDamageableInterface = $ownerLayer;
        $damageableInterface = $collidableInterfaceCompositeInterface;
        $this->damageUtil->process_2($ownerDamageableInterface, $damageableInterface);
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
function jclinit_CollidableWeaponBehavior(): void {
    \org\allbinary\game\layer\weapon\CollidableWeaponBehavior::jclinit();
}

