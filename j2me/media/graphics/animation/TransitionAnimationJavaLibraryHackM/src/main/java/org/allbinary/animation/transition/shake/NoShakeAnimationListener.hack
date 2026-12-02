// Generated Code Do Not Modify
namespace org\allbinary\animation\transition\shake;

class NoShakeAnimationListener extends \org\allbinary\animation\transition\shake\ShakeAnimationListener {
    public static bool $jci_NoShakeAnimationListener = false;
    public static dynamic $NO_SHAKE_ANIMATION_LISTENER = null;

    public static function jclinit(): void {
        if (self::$jci_NoShakeAnimationListener) {
            return;
        }
        self::$jci_NoShakeAnimationListener = true;
        self::$NO_SHAKE_ANIMATION_LISTENER = (new \org\allbinary\animation\transition\shake\NoShakeAnimationListener())->jinit_NoShakeAnimationListener_0();
    }

    public function initFields_NoShakeAnimationListener(): this {
        return $this;
    }

    public function jinit_NoShakeAnimationListener_0(): this {
        $this->jinit_ShakeAnimationListener_0();
        $this->initFields_NoShakeAnimationListener();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoShakeAnimationListener(): void {
    \org\allbinary\animation\transition\shake\NoShakeAnimationListener::jclinit();
}

