// Generated Code Do Not Modify
namespace org\allbinary\animation;

class NullIndexedAnimation extends \org\allbinary\animation\IndexedAnimation {
    public static bool $jci_NullIndexedAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_NullIndexedAnimation) {
            return;
        }
        self::$jci_NullIndexedAnimation = true;
    }

    public function initFields_NullIndexedAnimation(): this {
        return $this;
    }
    public function jinit_NullIndexedAnimation_1(dynamic $animationBehavior): this {
        $this->jinit_IndexedAnimation_1($animationBehavior);
        $this->initFields_NullIndexedAnimation();
        return $this;
    }
    public function getAnimationSize_0(): int {
        return 0;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullIndexedAnimation(): void {
    \org\allbinary\animation\NullIndexedAnimation::jclinit();
}

