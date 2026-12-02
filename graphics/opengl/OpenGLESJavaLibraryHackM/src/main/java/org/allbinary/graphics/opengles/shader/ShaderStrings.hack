// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class ShaderStrings extends \java\lang\Object_ {
    public dynamic $NO_PROGRAM_HANDLE = null;
    public dynamic $UNIFORM_BLOCK_HANDLE = null;
    public dynamic $UNIFORM_HANDLE = null;
    public dynamic $UNIFORM_ATTRIBUTE_HANDLE = null;
    public static bool $jci_ShaderStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ShaderStrings) {
            return;
        }
        self::$jci_ShaderStrings = true;
        self::$instance = (new \org\allbinary\graphics\opengles\shader\ShaderStrings())->jinit_ShaderStrings_0();
    }

    public function initFields_ShaderStrings(): this {
        $this->NO_PROGRAM_HANDLE = 'No program handle';
        $this->UNIFORM_BLOCK_HANDLE = 'Uniform Block Handle: ';
        $this->UNIFORM_HANDLE = 'Uniform Handle: ';
        $this->UNIFORM_ATTRIBUTE_HANDLE = 'Uniform Attribute Handle: ';
        return $this;
    }

    public function jinit_ShaderStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ShaderStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_ShaderStrings(): void {
    \org\allbinary\graphics\opengles\shader\ShaderStrings::jclinit();
}

