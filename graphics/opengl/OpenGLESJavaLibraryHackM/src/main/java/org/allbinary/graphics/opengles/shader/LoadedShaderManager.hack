// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class LoadedShaderManager extends \java\lang\Object_ {
    public static bool $jci_LoadedShaderManager = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LoadedShaderManager) {
            return;
        }
        self::$jci_LoadedShaderManager = true;
        self::$instance = (new \org\allbinary\graphics\opengles\shader\ShaderManager())->jinit_ShaderManager_2(-1, -1);
    }

    public function initFields_LoadedShaderManager(): this {
        return $this;
    }

    public function jinit_LoadedShaderManager_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LoadedShaderManager();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_LoadedShaderManager(): void {
    \org\allbinary\graphics\opengles\shader\LoadedShaderManager::jclinit();
}

