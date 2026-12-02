// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class ModifierOpenGLESImageProcessor extends \org\allbinary\image\opengles\OpenGLESImageProcessor {
    public static bool $jci_ModifierOpenGLESImageProcessor = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_ModifierOpenGLESImageProcessor) {
            return;
        }
        self::$jci_ModifierOpenGLESImageProcessor = true;
        self::$instanceC = (new \org\allbinary\image\opengles\ModifierOpenGLESImageProcessor())->jinit_ModifierOpenGLESImageProcessor_0();
    }

    public function initFields_ModifierOpenGLESImageProcessor(): this {
        return $this;
    }

    public function jinit_ModifierOpenGLESImageProcessor_0(): this {
        $this->jinit_OpenGLESImageProcessor_0();
        $this->initFields_ModifierOpenGLESImageProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function colorMask_5(dynamic $gl, num $red, num $green, num $blue, num $alpha): void {
        $gl->glColor4f_4($red, $green, $blue, $alpha);
    }
}

<<__DynamicallyCallable>>
function jclinit_ModifierOpenGLESImageProcessor(): void {
    \org\allbinary\image\opengles\ModifierOpenGLESImageProcessor::jclinit();
}

