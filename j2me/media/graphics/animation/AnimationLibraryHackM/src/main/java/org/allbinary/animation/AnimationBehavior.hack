// Generated Code Do Not Modify
namespace org\allbinary\animation;

class AnimationBehavior extends \java\lang\Object_ {
    public static bool $jci_AnimationBehavior = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AnimationBehavior) {
            return;
        }
        self::$jci_AnimationBehavior = true;
        self::$instance = (new \org\allbinary\animation\AnimationBehavior())->jinit_AnimationBehavior_0();
    }

    public function initFields_AnimationBehavior(): this {
        return $this;
    }

    public function jinit_AnimationBehavior_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AnimationBehavior();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function reset_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_AnimationBehavior(): void {
    \org\allbinary\animation\AnimationBehavior::jclinit();
}

