// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLESImageTranslate extends \java\lang\Object_ {
    public static bool $jci_OpenGLESImageTranslate = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLESImageTranslate) {
            return;
        }
        self::$jci_OpenGLESImageTranslate = true;
        self::$instance = (new \org\allbinary\image\opengles\OpenGLESImageTranslate())->jinit_OpenGLESImageTranslate_0();
    }

    public function initFields_OpenGLESImageTranslate(): this {
        return $this;
    }

    public function jinit_OpenGLESImageTranslate_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLESImageTranslate();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function translate_4(dynamic $gl, dynamic $openGLESImage, num $x, num $y): void {
        $openGLESImage->imageProcessor->translate_3($gl, $x, $y);
    }
    public function translate2_2(dynamic $gl, dynamic $openGLESImage): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESImageTranslate(): void {
    \org\allbinary\image\opengles\OpenGLESImageTranslate::jclinit();
}

