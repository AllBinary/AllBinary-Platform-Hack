// Generated Code Do Not Modify
namespace org\platform\graphics;

class OpenGLImageUtil extends \org\allbinary\image\opengles\OpenGLImageUtilBase {
    public static bool $jci_OpenGLImageUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLImageUtil) {
            return;
        }
        self::$jci_OpenGLImageUtil = true;
        self::$instance = (new \org\platform\graphics\OpenGLImageUtil())->jinit_OpenGLImageUtil_0();
    }

    public function initFields_OpenGLImageUtil(): this {
        return $this;
    }

    public function jinit_OpenGLImageUtil_0(): this {
        $this->jinit_OpenGLImageUtilBase_0();
        $this->initFields_OpenGLImageUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLImageUtil(): void {
    \org\platform\graphics\OpenGLImageUtil::jclinit();
}

