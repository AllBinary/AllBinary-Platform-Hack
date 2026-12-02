// Generated Code Do Not Modify
namespace org\allbinary\animation;

class IndexedAnimationBehaviorFactory extends \org\allbinary\animation\AnimationBehaviorFactory {
    public int $frameDelayTime = 0;
    public int $loopTotal = 0;
    public static bool $jci_IndexedAnimationBehaviorFactory = false;

    public static function jclinit(): void {
        if (self::$jci_IndexedAnimationBehaviorFactory) {
            return;
        }
        self::$jci_IndexedAnimationBehaviorFactory = true;
    }

    public function initFields_IndexedAnimationBehaviorFactory(): this {
        return $this;
    }
    public function jinit_IndexedAnimationBehaviorFactory_2(int $loopTotal, int $frameDelayTime): this {
        $this->jinit_AnimationBehaviorFactory_0();
        $this->initFields_IndexedAnimationBehaviorFactory();
        $this->loopTotal = $loopTotal;
        $this->frameDelayTime = $frameDelayTime;
        return $this;
    }
    public function getOrCreateInstance_0(): dynamic {
        return (new \org\allbinary\animation\IndexedAnimationBehavior())->jinit_IndexedAnimationBehavior_2($this->loopTotal, $this->frameDelayTime);
    }
}

<<__DynamicallyCallable>>
function jclinit_IndexedAnimationBehaviorFactory(): void {
    \org\allbinary\animation\IndexedAnimationBehaviorFactory::jclinit();
}

