// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class OpenGLUtil extends \java\lang\Object_ {
    public static bool $jci_OpenGLUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLUtil) {
            return;
        }
        self::$jci_OpenGLUtil = true;
        self::$instance = (new \org\allbinary\graphics\opengles\OpenGLUtil())->jinit_OpenGLUtil_0();
    }

    public function initFields_OpenGLUtil(): this {
        return $this;
    }

    public function jinit_OpenGLUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function addImage_1(dynamic $image): dynamic {
        return $image;
    }
    public function clear_0(): void {
    }
    public function addRunnable_1(dynamic $runnable): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLUtil(): void {
    \org\allbinary\graphics\opengles\OpenGLUtil::jclinit();
}

