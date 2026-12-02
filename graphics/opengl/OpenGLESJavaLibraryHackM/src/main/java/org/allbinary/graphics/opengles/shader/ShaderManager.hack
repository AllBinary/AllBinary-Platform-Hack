// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class ShaderManager extends \java\lang\Object_ {
    public dynamic $commonStrings = null;
    public dynamic $LOAD_SHADER = null;
    public dynamic $__VERSION__ = null;
    public int $GL_VERTEX_SHADER = 0;
    public int $GL_FRAGMENT_SHADER = 0;
    public static bool $jci_ShaderManager = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ShaderManager) {
            return;
        }
        self::$jci_ShaderManager = true;
        self::$instance = (new \org\allbinary\graphics\opengles\shader\ShaderManager())->jinit_ShaderManager_2(-1, -1);
    }

    public function initFields_ShaderManager(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->LOAD_SHADER = 'loadShader';
        $this->__VERSION__ = '__VERSION__';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ShaderManager_2(int $GL_VERTEX_SHADER, int $GL_FRAGMENT_SHADER): this {
        $this->jinit_Object_0();
        $this->initFields_ShaderManager();
        $this->GL_VERTEX_SHADER = $GL_VERTEX_SHADER;
        $this->GL_FRAGMENT_SHADER = $GL_FRAGMENT_SHADER;
        return $this;
    }
    public function load_4(dynamic $gl, dynamic $resource, dynamic $shaderAsStringArray, int $shaderType): int {
        return -1;
    }
    public function loadShader_4(dynamic $gl, dynamic $resource, dynamic $stringList, int $shaderType): int {
        return -1;
    }
}

<<__DynamicallyCallable>>
function jclinit_ShaderManager(): void {
    \org\allbinary\graphics\opengles\shader\ShaderManager::jclinit();
}

