// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class OpenGLVersionValidator extends \java\lang\Object_ {
    public int $EGL_CONTEXT_CLIENT_VERSION_VALUE = 0;
    public static bool $jci_OpenGLVersionValidator = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLVersionValidator) {
            return;
        }
        self::$jci_OpenGLVersionValidator = true;
        self::$instance = (new \org\allbinary\graphics\opengles\OpenGLVersionValidator())->jinit_OpenGLVersionValidator_0();
    }

    public function initFields_OpenGLVersionValidator(): this {
        $this->EGL_CONTEXT_CLIENT_VERSION_VALUE = -1;
        return $this;
    }

    public function jinit_OpenGLVersionValidator_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLVersionValidator();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function isGL31OrHigher_0(): bool {
        return false;
    }
    public function isAvailable_1(dynamic $glVersionRequired): bool {
        return false;
    }
    public function setShaderComposite_2(dynamic $shaderComposite, dynamic $anyType): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLVersionValidator(): void {
    \org\allbinary\graphics\opengles\OpenGLVersionValidator::jclinit();
}

