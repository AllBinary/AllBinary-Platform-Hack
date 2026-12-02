// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class OpenGLFeatureUtil extends \java\lang\Object_ {
    public static bool $jci_OpenGLFeatureUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLFeatureUtil) {
            return;
        }
        self::$jci_OpenGLFeatureUtil = true;
        self::$instance = (new \org\allbinary\graphics\opengles\OpenGLFeatureUtil())->jinit_OpenGLFeatureUtil_0();
    }

    public function initFields_OpenGLFeatureUtil(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_OpenGLFeatureUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLFeatureUtil();
        return $this;
    }
    public function isAnyThreed_0(): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLFeatureUtil(): void {
    \org\allbinary\graphics\opengles\OpenGLFeatureUtil::jclinit();
}

