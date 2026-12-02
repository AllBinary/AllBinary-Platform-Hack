// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class Shader extends \java\lang\Object_ {
    public dynamic $shaderName = null;
    public dynamic $shaderStringList = null;
    public dynamic $shaderAsString = null;
    public int $shaderHandle = 0;
    public static bool $jci_Shader = false;

    public static function jclinit(): void {
        if (self::$jci_Shader) {
            return;
        }
        self::$jci_Shader = true;
    }

    public function initFields_Shader(): this {
        $this->shaderName = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->shaderStringList = \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0();
        $this->shaderAsString = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        return $this;
    }

    public function jinit_Shader_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Shader();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_Shader(): void {
    \org\allbinary\graphics\opengles\shader\Shader::jclinit();
}

