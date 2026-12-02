// Generated Code Do Not Modify
namespace org\allbinary\animation;

class IndexedAnimationBehavior extends \org\allbinary\animation\AnimationBehavior {
    public int $frameDelayTime = 0;
    public int $loopTotal = 0;
    public int $elapsedTime = 0;
    public int $loopIndex = 0;
    public static bool $jci_IndexedAnimationBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_IndexedAnimationBehavior) {
            return;
        }
        self::$jci_IndexedAnimationBehavior = true;
    }

    public function initFields_IndexedAnimationBehavior(): this {
        return $this;
    }
    public function jinit_IndexedAnimationBehavior_2(int $loopTotal, int $frameDelayTime): this {
        $this->jinit_AnimationBehavior_0();
        $this->initFields_IndexedAnimationBehavior();
        $this->loopTotal = $loopTotal;
        $this->frameDelayTime = $frameDelayTime;
        return $this;
    }
    public function reset_0(): void {
        $this->loopIndex = 0;
    }
}

<<__DynamicallyCallable>>
function jclinit_IndexedAnimationBehavior(): void {
    \org\allbinary\animation\IndexedAnimationBehavior::jclinit();
}

