// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class OpenGLObject3dProcessor extends \java\lang\Object_ {
    public dynamic $commonStrings = null;
    public static bool $jci_OpenGLObject3dProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLObject3dProcessor) {
            return;
        }
        self::$jci_OpenGLObject3dProcessor = true;
    }

    public function initFields_OpenGLObject3dProcessor(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_OpenGLObject3dProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLObject3dProcessor();
        return $this;
    }
    public function process_2(dynamic $gl, dynamic $object3d): void {
    }
    public function process_3(dynamic $gl, dynamic $object3d, int $index): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLObject3dProcessor(): void {
    \org\allbinary\graphics\opengles\shader\OpenGLObject3dProcessor::jclinit();
}

