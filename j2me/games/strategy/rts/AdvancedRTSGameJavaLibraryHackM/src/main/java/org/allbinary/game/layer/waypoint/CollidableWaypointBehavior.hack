// Generated Code Do Not Modify
namespace org\allbinary\game\layer\waypoint;

class CollidableWaypointBehavior extends \org\allbinary\game\layer\CollidableRTSBehavior {
    public static bool $jci_CollidableWaypointBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_CollidableWaypointBehavior) {
            return;
        }
        self::$jci_CollidableWaypointBehavior = true;
    }

    public function initFields_CollidableWaypointBehavior(): this {
        return $this;
    }
    public function jinit_CollidableWaypointBehavior_1(bool $collidable): this {
        $this->jinit_CollidableRTSBehavior_1($collidable);
        $this->initFields_CollidableWaypointBehavior();
        return $this;
    }
    public function isCollision_2(dynamic $ownerLayer, dynamic $collisionLayer): bool {
        return false;
    }
    public function collide_2(dynamic $ownerLayer, dynamic $collisionLayer): void {
    }
    public function isCollisionInterface_2(dynamic $ownerLayer, dynamic $collidableInterface): bool {
        return false;
    }
    public function collideInterface_2(dynamic $ownerLayer, dynamic $collidableInterface): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_CollidableWaypointBehavior(): void {
    \org\allbinary\game\layer\waypoint\CollidableWaypointBehavior::jclinit();
}

