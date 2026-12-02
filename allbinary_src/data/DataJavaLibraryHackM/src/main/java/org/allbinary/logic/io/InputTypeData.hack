// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class InputTypeData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public static bool $jci_InputTypeData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_InputTypeData) {
            return;
        }
        self::$jci_InputTypeData = true;
        self::$instance = (new \org\allbinary\logic\io\InputTypeData())->jinit_InputTypeData_0();
    }

    public function initFields_InputTypeData(): this {
        $this->NAME = 'INPUT_TYPE_NAME';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_InputTypeData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputTypeData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputTypeData(): void {
    \org\allbinary\logic\io\InputTypeData::jclinit();
}

