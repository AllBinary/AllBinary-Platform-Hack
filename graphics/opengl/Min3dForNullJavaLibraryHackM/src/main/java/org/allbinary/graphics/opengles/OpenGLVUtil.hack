// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class OpenGLVUtil extends \org\allbinary\graphics\opengles\OpenGLVUtilBase {
    public static bool $jci_OpenGLVUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLVUtil) {
            return;
        }
        self::$jci_OpenGLVUtil = true;
        self::$instance = (new \org\allbinary\graphics\opengles\OpenGLVUtil())->jinit_OpenGLVUtil_0();
    }

    public function initFields_OpenGLVUtil(): this {
        return $this;
    }

    public function jinit_OpenGLVUtil_0(): this {
        $this->jinit_OpenGLVUtilBase_0();
        $this->initFields_OpenGLVUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLVUtil(): void {
    \org\allbinary\graphics\opengles\OpenGLVUtil::jclinit();
}

