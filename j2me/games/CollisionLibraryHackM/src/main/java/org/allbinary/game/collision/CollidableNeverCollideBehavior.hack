// Generated Code Do Not Modify
namespace org\allbinary\game\collision;

class CollidableNeverCollideBehavior extends \org\allbinary\game\collision\CollidableBaseBehavior {
    public static bool $jci_CollidableNeverCollideBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_CollidableNeverCollideBehavior) {
            return;
        }
        self::$jci_CollidableNeverCollideBehavior = true;
    }

    public function initFields_CollidableNeverCollideBehavior(): this {
        return $this;
    }
    public function jinit_CollidableNeverCollideBehavior_1(bool $isCollidable): this {
        $this->jinit_CollidableBaseBehavior_1($isCollidable);
        $this->initFields_CollidableNeverCollideBehavior();
        return $this;
    }
    public function isCollision_2(dynamic $ownerLayer, dynamic $allbinaryCollidableLayer): bool {
        return false;
    }
    public function collide_2(dynamic $ownerLayer, dynamic $allbinaryCollidableLayer): void {
    }
    public function collideInterface_2(dynamic $ownerLayer, dynamic $collidableInterfaceCompositeInterface): void {
    }
    public function isCollisionInterface_2(dynamic $ownerLayer, dynamic $collidableInterfaceCompositeInterface): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_CollidableNeverCollideBehavior(): void {
    \org\allbinary\game\collision\CollidableNeverCollideBehavior::jclinit();
}

