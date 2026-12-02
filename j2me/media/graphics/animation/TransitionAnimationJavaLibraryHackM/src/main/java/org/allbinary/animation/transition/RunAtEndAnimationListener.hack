// Generated Code Do Not Modify
namespace org\allbinary\animation\transition;

class RunAtEndAnimationListener extends \java\lang\Object_ implements \org\allbinary\animation\transition\AnimationListenerInterface {
    public dynamic $runnable = null;
    public static bool $jci_RunAtEndAnimationListener = false;

    public static function jclinit(): void {
        if (self::$jci_RunAtEndAnimationListener) {
            return;
        }
        self::$jci_RunAtEndAnimationListener = true;
    }

    public function initFields_RunAtEndAnimationListener(): this {
        return $this;
    }
    public function jinit_RunAtEndAnimationListener_1(dynamic $runnable): this {
        $this->jinit_Object_0();
        $this->initFields_RunAtEndAnimationListener();
        $this->runnable = $runnable;
        return $this;
    }
    public function onPlatformAnimationStart_0(): void {
    }
    public function onPlatformAnimationEnd_0(): void {
    }
    public function onPlatformAnimationRepeat_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_RunAtEndAnimationListener(): void {
    \org\allbinary\animation\transition\RunAtEndAnimationListener::jclinit();
}

