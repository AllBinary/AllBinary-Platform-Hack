// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class ShaderUpdater extends \java\lang\Object_ {
    public dynamic $commonStrings = null;
    public dynamic $rendererStrings = null;
    public static bool $jci_ShaderUpdater = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ShaderUpdater) {
            return;
        }
        self::$jci_ShaderUpdater = true;
        self::$instance = (new \org\allbinary\graphics\opengles\shader\ShaderUpdater())->jinit_ShaderUpdater_0();
    }

    public function initFields_ShaderUpdater(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->rendererStrings = \org\allbinary\graphics\opengles\renderer\RendererStrings::getInstance_0();
        return $this;
    }

    public function jinit_ShaderUpdater_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ShaderUpdater();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function onSurfaceCreated_2(dynamic $gl, dynamic $eglConfig): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ShaderUpdater(): void {
    \org\allbinary\graphics\opengles\shader\ShaderUpdater::jclinit();
}

