// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class OpenGLCapabilities extends \java\lang\Object_ {
    public bool $CUSTOM_GL_SURFACE_VIEW = false;
    public dynamic $VERSION_1_0 = null;
    public dynamic $VERSION_1_1 = null;
    public dynamic $VERSION_2_0 = null;
    public dynamic $VERSION_3_0 = null;
    public dynamic $VERSION_3_1 = null;
    public dynamic $VERSION_3_2 = null;
    public dynamic $VERSION_HIGHER_THAN_EXISTS = null;
    public dynamic $glVersion = null;
    public int $shaderVersion = 0;
    public dynamic $glInstanceVersion = null;
    public int $maxTextureSize = 0;
    public static bool $jci_OpenGLCapabilities = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLCapabilities) {
            return;
        }
        self::$jci_OpenGLCapabilities = true;
        self::$instance = (new \org\allbinary\graphics\opengles\OpenGLCapabilities())->jinit_OpenGLCapabilities_0();
    }

    public function initFields_OpenGLCapabilities(): this {
        $this->CUSTOM_GL_SURFACE_VIEW = true;
        $this->VERSION_1_0 = '1.0';
        $this->VERSION_1_1 = '1.1';
        $this->VERSION_2_0 = '2.0';
        $this->VERSION_3_0 = '3.0';
        $this->VERSION_3_1 = '3.1';
        $this->VERSION_3_2 = '3.2';
        $this->VERSION_HIGHER_THAN_EXISTS = '999.999';
        $this->glVersion = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->shaderVersion = 0;
        $this->glInstanceVersion = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->maxTextureSize = 64;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_OpenGLCapabilities_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLCapabilities();
        return $this;
    }
    public function isInitialized_0(): bool {
        return true;
    }
    public function initCapabilities_1(dynamic $gl): void {
    }
    public function isGlExtensionDrawTexture_0(): bool {
        return false;
    }
    public function getGlVersion_0(): dynamic {
        return $this->glVersion;
    }
    public function isVertexBufferObjectSupport_0(): bool {
        return false;
    }
    public function isTextureSizeValid_1(int $widthAndHeight): bool {
        return true;
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLCapabilities(): void {
    \org\allbinary\graphics\opengles\OpenGLCapabilities::jclinit();
}

