// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLESImageExclusionUtil extends \java\lang\Object_ {
    public dynamic $list = null;
    public static bool $jci_OpenGLESImageExclusionUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLESImageExclusionUtil) {
            return;
        }
        self::$jci_OpenGLESImageExclusionUtil = true;
        self::$instance = (new \org\allbinary\image\opengles\OpenGLESImageExclusionUtil())->jinit_OpenGLESImageExclusionUtil_0();
    }

    public function initFields_OpenGLESImageExclusionUtil(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }

    public function jinit_OpenGLESImageExclusionUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLESImageExclusionUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function isCustomScaling_1(dynamic $image): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESImageExclusionUtil(): void {
    \org\allbinary\image\opengles\OpenGLESImageExclusionUtil::jclinit();
}

