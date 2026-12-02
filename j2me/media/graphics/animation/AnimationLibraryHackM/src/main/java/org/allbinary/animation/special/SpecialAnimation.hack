// Generated Code Do Not Modify
namespace org\allbinary\animation\special;

class SpecialAnimation extends \org\allbinary\animation\IndexedAnimation implements \org\allbinary\animation\special\SpecialAnimationInterface {
    public static bool $jci_SpecialAnimation = false;
    public static dynamic $NULL_SPECIAL_ANIMATION = null;

    public static function jclinit(): void {
        if (self::$jci_SpecialAnimation) {
            return;
        }
        self::$jci_SpecialAnimation = true;
        self::$NULL_SPECIAL_ANIMATION = (new \org\allbinary\animation\special\SpecialAnimation())->jinit_SpecialAnimation_1((new \org\allbinary\animation\IndexedAnimationBehavior())->jinit_IndexedAnimationBehavior_2(1, 250));
    }

    public function initFields_SpecialAnimation(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$NULL_SPECIAL_ANIMATION;
    }
    public function jinit_SpecialAnimation_1(dynamic $animationBehavior): this {
        $this->jinit_IndexedAnimation_1($animationBehavior);
        $this->initFields_SpecialAnimation();
        return $this;
    }
    public function nextFrame_0(): void {
        $indexedAnimationBehavior = ($this->animationBehaviorP);
        $indexedAnimationBehavior->loopIndex = \JR::i32($indexedAnimationBehavior->loopIndex + 1);
    }
    public function setLastFrame_0(): void {
    }
    public function isComplete_0(): bool {
        return false;
    }
    public function open_0(): void {
    }
    public function close_0(): void {
    }
    public function process_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialAnimation(): void {
    \org\allbinary\animation\special\SpecialAnimation::jclinit();
}

