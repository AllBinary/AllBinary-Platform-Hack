// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class CollidableDestroyableDamageableBehavior extends \org\allbinary\game\collision\CollidableBaseBehavior {
    public dynamic $damageUtil = null;
    public static bool $jci_CollidableDestroyableDamageableBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_CollidableDestroyableDamageableBehavior) {
            return;
        }
        self::$jci_CollidableDestroyableDamageableBehavior = true;
    }

    public function initFields_CollidableDestroyableDamageableBehavior(): this {
        $this->damageUtil = \org\allbinary\game\combat\damage\DamageUtil::getInstance_0();
        return $this;
    }
    public function jinit_CollidableDestroyableDamageableBehavior_1(bool $collidable): this {
        $this->jinit_CollidableBaseBehavior_1($collidable);
        $this->initFields_CollidableDestroyableDamageableBehavior();
        return $this;
    }
    public function isCollision_2(dynamic $ownerLayer, dynamic $collisionLayer): bool {
        if ((!\JR::same($ownerLayer->getGroupInterface_0()->a[0], $collisionLayer->getGroupInterface_0()->a[0]))) {
            return parent::isCollision_2($ownerLayer, $collisionLayer);
        }
        return false;
    }
    public function collide_2(dynamic $ownerLayer, dynamic $collidableInterfaceCompositeInterface): void {
        $ownerCollidableDestroyableDamageableLayer = $ownerLayer;
        $collidableDestroyableDamageableLayer = $collidableInterfaceCompositeInterface;
        $ownerCollidableDestroyableDamageableLayer->damage_2($collidableDestroyableDamageableLayer->getDamage_1(0), 0);
    }
    public function isCollisionInterface_2(dynamic $ownerLayer, dynamic $collidableInterfaceCompositeInterface): bool {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2('No Longer Used', $this);
        return false;
    }
    public function collideInterface_2(dynamic $ownerLayer, dynamic $collidableInterfaceCompositeInterface): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2('No Longer Used', $this);
    }
}

<<__DynamicallyCallable>>
function jclinit_CollidableDestroyableDamageableBehavior(): void {
    \org\allbinary\game\layer\special\CollidableDestroyableDamageableBehavior::jclinit();
}

