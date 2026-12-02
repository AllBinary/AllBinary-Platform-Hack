// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class ScreenCapture extends \java\lang\Object_ {
    public static bool $jci_ScreenCapture = false;

    public static function jclinit(): void {
        if (self::$jci_ScreenCapture) {
            return;
        }
        self::$jci_ScreenCapture = true;
    }

    public function initFields_ScreenCapture(): this {
        return $this;
    }

    public function jinit_ScreenCapture_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ScreenCapture();
        return $this;
    }
    public function saveFrame_0(): void {
    }
    public function startRecording_0(): void {
    }
    public function endRecording_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ScreenCapture(): void {
    \org\allbinary\graphics\ScreenCapture::jclinit();
}

