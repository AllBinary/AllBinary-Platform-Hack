// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLESImageProcessor extends \java\lang\Object_ {
    public static bool $jci_OpenGLESImageProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLESImageProcessor) {
            return;
        }
        self::$jci_OpenGLESImageProcessor = true;
        self::$instance = (new \org\allbinary\image\opengles\OpenGLESImageProcessor())->jinit_OpenGLESImageProcessor_0();
    }

    public function initFields_OpenGLESImageProcessor(): this {
        return $this;
    }

    public function jinit_OpenGLESImageProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLESImageProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function translate_3(dynamic $gl, num $translateX, num $translateY): void {
    }
    public function rotate_2(dynamic $gl, num $angle): void {
    }
    public function scale_3(dynamic $gl, num $scaleX, num $scaleY): void {
    }
    public function colorMask_5(dynamic $gl, num $red, num $green, num $blue, num $alpha): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESImageProcessor(): void {
    \org\allbinary\image\opengles\OpenGLESImageProcessor::jclinit();
}

