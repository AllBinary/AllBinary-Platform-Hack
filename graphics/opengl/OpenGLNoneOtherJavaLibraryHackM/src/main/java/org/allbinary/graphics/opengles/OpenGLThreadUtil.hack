// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class OpenGLThreadUtil extends \java\lang\Object_ {
    public static bool $jci_OpenGLThreadUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLThreadUtil) {
            return;
        }
        self::$jci_OpenGLThreadUtil = true;
        self::$instance = (new \org\allbinary\graphics\opengles\OpenGLThreadUtil())->jinit_OpenGLThreadUtil_0();
    }

    public function initFields_OpenGLThreadUtil(): this {
        return $this;
    }

    public function jinit_OpenGLThreadUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLThreadUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function set_1(dynamic $glSurfaceView): void {
    }
    public function onPause_0(): void {
    }
    public function onResume_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLThreadUtil(): void {
    \org\allbinary\graphics\opengles\OpenGLThreadUtil::jclinit();
}

