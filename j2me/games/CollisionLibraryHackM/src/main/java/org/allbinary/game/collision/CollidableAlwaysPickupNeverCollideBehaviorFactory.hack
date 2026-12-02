// Generated Code Do Not Modify
namespace org\allbinary\game\collision;

class CollidableAlwaysPickupNeverCollideBehaviorFactory extends \org\allbinary\game\collision\CollidableBaseBehaviorFactory {
    public dynamic $instance = null;
    public static bool $jci_CollidableAlwaysPickupNeverCollideBehaviorFactory = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_CollidableAlwaysPickupNeverCollideBehaviorFactory) {
            return;
        }
        self::$jci_CollidableAlwaysPickupNeverCollideBehaviorFactory = true;
        self::$instanceC = (new \org\allbinary\game\collision\CollidableAlwaysPickupNeverCollideBehaviorFactory())->jinit_CollidableAlwaysPickupNeverCollideBehaviorFactory_0();
    }

    public function initFields_CollidableAlwaysPickupNeverCollideBehaviorFactory(): this {
        $this->instance = (new \org\allbinary\game\collision\CollidableAlwaysPickupNeverCollideBehavior())->jinit_CollidableAlwaysPickupNeverCollideBehavior_0();
        return $this;
    }

    public function jinit_CollidableAlwaysPickupNeverCollideBehaviorFactory_0(): this {
        $this->jinit_CollidableBaseBehaviorFactory_0();
        $this->initFields_CollidableAlwaysPickupNeverCollideBehaviorFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function createBehavior_0(): dynamic {
        return $this->instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_CollidableAlwaysPickupNeverCollideBehaviorFactory(): void {
    \org\allbinary\game\collision\CollidableAlwaysPickupNeverCollideBehaviorFactory::jclinit();
}

