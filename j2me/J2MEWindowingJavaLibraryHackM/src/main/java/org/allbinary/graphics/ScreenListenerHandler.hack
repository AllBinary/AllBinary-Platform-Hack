// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class ScreenListenerHandler extends \java\lang\Object_ {
    public dynamic $screenListenerInterface = null;
    public static bool $jci_ScreenListenerHandler = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ScreenListenerHandler) {
            return;
        }
        self::$jci_ScreenListenerHandler = true;
        self::$instance = (new \org\allbinary\graphics\ScreenListenerHandler())->jinit_ScreenListenerHandler_0();
    }

    public function initFields_ScreenListenerHandler(): this {
        $this->screenListenerInterface = (new \org\allbinary\graphics\ScreenEmptyListener())->jinit_ScreenEmptyListener_0();
        return $this;
    }

    public function jinit_ScreenListenerHandler_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ScreenListenerHandler();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setListener_1(dynamic $screenListenerInterface): void {
        $this->screenListenerInterface = $screenListenerInterface;
    }
    public function fireWithState_1(bool $isFullScreen): void {
        $this->screenListenerInterface->onFullScreen_1($isFullScreen);
    }
    public function fire_0(): void {
        $this->screenListenerInterface->onFullScreenDisplay_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ScreenListenerHandler(): void {
    \org\allbinary\graphics\ScreenListenerHandler::jclinit();
}

