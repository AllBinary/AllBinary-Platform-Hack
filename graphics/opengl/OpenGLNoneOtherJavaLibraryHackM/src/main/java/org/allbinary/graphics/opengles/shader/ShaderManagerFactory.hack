// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class ShaderManagerFactory extends \java\lang\Object_ {
    public static bool $jci_ShaderManagerFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ShaderManagerFactory) {
            return;
        }
        self::$jci_ShaderManagerFactory = true;
        self::$instance = (new \org\allbinary\graphics\opengles\shader\ShaderManagerFactory())->jinit_ShaderManagerFactory_0();
    }

    public function initFields_ShaderManagerFactory(): this {
        return $this;
    }

    public function jinit_ShaderManagerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ShaderManagerFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function create_0(): dynamic {
        return \org\allbinary\graphics\opengles\shader\ShaderManager::getInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ShaderManagerFactory(): void {
    \org\allbinary\graphics\opengles\shader\ShaderManagerFactory::jclinit();
}

