// Generated Code Do Not Modify
namespace org\allbinary\device;

class OpenGLESGraphics extends \javax\microedition\lcdui\Graphics implements \org\allbinary\image\opengles\OpenGLSurfaceChangedInterface, \org\allbinary\device\GraphicsInterface {
    public dynamic $commonStrings = null;
    public dynamic $gl = null;
    public static bool $jci_OpenGLESGraphics = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLESGraphics) {
            return;
        }
        self::$jci_OpenGLESGraphics = true;
    }

    public function initFields_OpenGLESGraphics(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->gl = \org\allbinary\device\NullGL10::$NULL_GL10;
        return $this;
    }
    public function jinit_OpenGLESGraphics_0(): this {
        $this->jinit_Graphics_0();
        $this->initFields_OpenGLESGraphics();
        return $this;
    }
    public function updateGL_1(dynamic $gl): void {
    }
    public function set_1(dynamic $gl): void {
    }
    public function init_0(): void {
    }
    public function update_0(): void {
    }
    public function setOrthoginalMode_0(): void {
    }
    public function setCameraMode_0(): void {
    }
    public function getGl10_0(): dynamic {
        return $this->gl;
    }
    public function setFontDebug_2(dynamic $font, dynamic $fontDebug): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESGraphics(): void {
    \org\allbinary\device\OpenGLESGraphics::jclinit();
}

