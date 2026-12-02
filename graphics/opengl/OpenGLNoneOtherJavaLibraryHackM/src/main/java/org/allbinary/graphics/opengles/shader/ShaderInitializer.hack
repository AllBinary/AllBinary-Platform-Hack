// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class ShaderInitializer extends \java\lang\Object_ {
    public dynamic $commonStrings = null;
    public static bool $jci_ShaderInitializer = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ShaderInitializer) {
            return;
        }
        self::$jci_ShaderInitializer = true;
        self::$instance = (new \org\allbinary\graphics\opengles\shader\ShaderInitializer())->jinit_ShaderInitializer_0();
    }

    public function initFields_ShaderInitializer(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_ShaderInitializer_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ShaderInitializer();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function init_3(dynamic $gl, dynamic $shader, dynamic $attributeArray): int {
        return -1;
    }
}

<<__DynamicallyCallable>>
function jclinit_ShaderInitializer(): void {
    \org\allbinary\graphics\opengles\shader\ShaderInitializer::jclinit();
}

