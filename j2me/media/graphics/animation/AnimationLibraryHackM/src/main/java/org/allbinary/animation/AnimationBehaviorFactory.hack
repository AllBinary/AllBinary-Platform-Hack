// Generated Code Do Not Modify
namespace org\allbinary\animation;

class AnimationBehaviorFactory extends \java\lang\Object_ {
    public static bool $jci_AnimationBehaviorFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AnimationBehaviorFactory) {
            return;
        }
        self::$jci_AnimationBehaviorFactory = true;
        self::$instance = (new \org\allbinary\animation\AnimationBehaviorFactory())->jinit_AnimationBehaviorFactory_0();
    }

    public function initFields_AnimationBehaviorFactory(): this {
        return $this;
    }

    public function jinit_AnimationBehaviorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AnimationBehaviorFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getOrCreateInstance_0(): dynamic {
        return \org\allbinary\animation\AnimationBehavior::getInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_AnimationBehaviorFactory(): void {
    \org\allbinary\animation\AnimationBehaviorFactory::jclinit();
}

