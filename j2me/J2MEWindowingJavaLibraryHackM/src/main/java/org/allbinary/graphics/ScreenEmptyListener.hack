// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class ScreenEmptyListener extends \java\lang\Object_ implements \org\allbinary\graphics\ScreenListenerInterface {
    public static bool $jci_ScreenEmptyListener = false;

    public static function jclinit(): void {
        if (self::$jci_ScreenEmptyListener) {
            return;
        }
        self::$jci_ScreenEmptyListener = true;
    }

    public function initFields_ScreenEmptyListener(): this {
        return $this;
    }

    public function jinit_ScreenEmptyListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ScreenEmptyListener();
        return $this;
    }
    public function onFullScreen_1(bool $isFullScreen): void {
    }
    public function onFullScreenDisplay_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ScreenEmptyListener(): void {
    \org\allbinary\graphics\ScreenEmptyListener::jclinit();
}

