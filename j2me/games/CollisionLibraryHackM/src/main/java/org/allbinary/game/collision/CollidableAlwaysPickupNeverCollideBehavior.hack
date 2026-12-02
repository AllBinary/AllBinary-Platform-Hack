// Generated Code Do Not Modify
namespace org\allbinary\game\collision;

class CollidableAlwaysPickupNeverCollideBehavior extends \org\allbinary\game\collision\CollidableNeverCollideBehavior {
    public static bool $jci_CollidableAlwaysPickupNeverCollideBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_CollidableAlwaysPickupNeverCollideBehavior) {
            return;
        }
        self::$jci_CollidableAlwaysPickupNeverCollideBehavior = true;
    }

    public function initFields_CollidableAlwaysPickupNeverCollideBehavior(): this {
        return $this;
    }
    public function jinit_CollidableAlwaysPickupNeverCollideBehavior_0(): this {
        $this->jinit_CollidableNeverCollideBehavior_1(true);
        $this->initFields_CollidableAlwaysPickupNeverCollideBehavior();
        return $this;
    }
    public function getCollisionTypeWith_1(dynamic $layerInterface): dynamic {
        return \org\allbinary\game\collision\CollisionTypeFactory::getInstance_0()->PICKUP;
    }
}

<<__DynamicallyCallable>>
function jclinit_CollidableAlwaysPickupNeverCollideBehavior(): void {
    \org\allbinary\game\collision\CollidableAlwaysPickupNeverCollideBehavior::jclinit();
}

