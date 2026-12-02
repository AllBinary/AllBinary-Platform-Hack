// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class NullOpenGLTextureProcessor extends \java\lang\Object_ {
    public static bool $jci_NullOpenGLTextureProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NullOpenGLTextureProcessor) {
            return;
        }
        self::$jci_NullOpenGLTextureProcessor = true;
        self::$instance = (new \org\allbinary\graphics\opengles\shader\OpenGLObject3dProcessor())->jinit_OpenGLObject3dProcessor_0();
    }

    public function initFields_NullOpenGLTextureProcessor(): this {
        return $this;
    }

    public function jinit_NullOpenGLTextureProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullOpenGLTextureProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullOpenGLTextureProcessor(): void {
    \org\allbinary\graphics\opengles\shader\NullOpenGLTextureProcessor::jclinit();
}

