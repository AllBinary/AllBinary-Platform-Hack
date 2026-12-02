// Generated Code Do Not Modify
namespace org\allbinary\animation;

class NullIndexedAnimationInner extends \org\allbinary\animation\NullIndexedAnimation {
    public static bool $jci_NullIndexedAnimationInner = false;

    public static function jclinit(): void {
        if (self::$jci_NullIndexedAnimationInner) {
            return;
        }
        self::$jci_NullIndexedAnimationInner = true;
    }

    public function initFields_NullIndexedAnimationInner(): this {
        return $this;
    }
    public function jinit_NullIndexedAnimationInner_0(): this {
        $this->jinit_NullIndexedAnimation_1((new \org\allbinary\animation\IndexedAnimationBehavior())->jinit_IndexedAnimationBehavior_2(1, 250));
        $this->initFields_NullIndexedAnimationInner();
        return $this;
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullIndexedAnimationInner(): void {
    \org\allbinary\animation\NullIndexedAnimationInner::jclinit();
}

