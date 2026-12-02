// Generated Code Do Not Modify
namespace org\platform\opengl;

class OpenGLTextureFactory extends \org\allbinary\platform\opengles\PlatformTextureBaseFactory {
    public dynamic $gluUtils = null;
    public static bool $jci_OpenGLTextureFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLTextureFactory) {
            return;
        }
        self::$jci_OpenGLTextureFactory = true;
        self::$instance = (new \org\platform\opengl\OpenGLTextureFactory())->jinit_OpenGLTextureFactory_0();
    }

    public function initFields_OpenGLTextureFactory(): this {
        $this->gluUtils = \org\platform\opengl\OpenGLGLUUtils::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_OpenGLTextureFactory_0(): this {
        $this->jinit_PlatformTextureBaseFactory_0();
        $this->initFields_OpenGLTextureFactory();
        return $this;
    }
    public function load_6(dynamic $gl, int $target, int $level, dynamic $image, int $border, bool $flip): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLTextureFactory(): void {
    \org\platform\opengl\OpenGLTextureFactory::jclinit();
}

