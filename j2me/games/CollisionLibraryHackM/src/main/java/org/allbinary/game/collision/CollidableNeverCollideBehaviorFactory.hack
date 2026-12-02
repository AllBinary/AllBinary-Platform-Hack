// Generated Code Do Not Modify
namespace org\allbinary\game\collision;

class CollidableNeverCollideBehaviorFactory extends \org\allbinary\game\collision\CollidableBaseBehaviorFactory {
    public dynamic $instance = null;
    public static bool $jci_CollidableNeverCollideBehaviorFactory = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_CollidableNeverCollideBehaviorFactory) {
            return;
        }
        self::$jci_CollidableNeverCollideBehaviorFactory = true;
        self::$instanceC = (new \org\allbinary\game\collision\CollidableNeverCollideBehaviorFactory())->jinit_CollidableNeverCollideBehaviorFactory_0();
    }

    public function initFields_CollidableNeverCollideBehaviorFactory(): this {
        $this->instance = (new \org\allbinary\game\collision\CollidableNeverCollideBehavior())->jinit_CollidableNeverCollideBehavior_1(false);
        return $this;
    }

    public function jinit_CollidableNeverCollideBehaviorFactory_0(): this {
        $this->jinit_CollidableBaseBehaviorFactory_0();
        $this->initFields_CollidableNeverCollideBehaviorFactory();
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
function jclinit_CollidableNeverCollideBehaviorFactory(): void {
    \org\allbinary\game\collision\CollidableNeverCollideBehaviorFactory::jclinit();
}

