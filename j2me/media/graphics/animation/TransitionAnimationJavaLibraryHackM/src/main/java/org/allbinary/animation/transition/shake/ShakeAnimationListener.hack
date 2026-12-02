// Generated Code Do Not Modify
namespace org\allbinary\animation\transition\shake;

class ShakeAnimationListener extends \java\lang\Object_ {
    public static bool $jci_ShakeAnimationListener = false;

    public static function jclinit(): void {
        if (self::$jci_ShakeAnimationListener) {
            return;
        }
        self::$jci_ShakeAnimationListener = true;
    }

    public function initFields_ShakeAnimationListener(): this {
        return $this;
    }

    public function jinit_ShakeAnimationListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ShakeAnimationListener();
        return $this;
    }
    public function onSmallShakeEvent_0(): void {
    }
    public function onMediumShakeEvent_0(): void {
    }
    public function onLargeShakeEvent_0(): void {
    }
    public function onShakeEvent_1(dynamic $shakeEvent): void {
    }
    public function getType_0(): int {
        return 0;
    }
}

<<__DynamicallyCallable>>
function jclinit_ShakeAnimationListener(): void {
    \org\allbinary\animation\transition\shake\ShakeAnimationListener::jclinit();
}

