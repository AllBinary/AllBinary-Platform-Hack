// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class InputOutputTypeData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $FILE = null;
    public dynamic $RESPONSE = null;
    public dynamic $DB = null;
    public dynamic $JSP = null;
    public dynamic $JSP_FRAGMENT = null;
    public dynamic $PHP = null;
    public dynamic $ASP = null;
    public dynamic $PL = null;
    public dynamic $DEFAULT = null;
    public dynamic $DEFAULT_FRAGMENT = null;
    public static bool $jci_InputOutputTypeData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_InputOutputTypeData) {
            return;
        }
        self::$jci_InputOutputTypeData = true;
        self::$instance = (new \org\allbinary\logic\io\InputOutputTypeData())->jinit_InputOutputTypeData_0();
    }

    public function initFields_InputOutputTypeData(): this {
        $this->NAME = 'INPUT_OUTPUT_TYPE_NAME';
        $this->FILE = 'INPUT_OUTPUT_TYPE_FILE';
        $this->RESPONSE = 'INPUT_OUTPUT_TYPE_RESPONSE';
        $this->DB = 'INPUT_OUTPUT_TYPE_DB';
        $this->JSP = 'jsp';
        $this->JSP_FRAGMENT = 'jspf';
        $this->PHP = 'php';
        $this->ASP = 'asp';
        $this->PL = 'pl';
        $this->DEFAULT = $this->JSP;
        $this->DEFAULT_FRAGMENT = $this->JSP_FRAGMENT;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_InputOutputTypeData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputOutputTypeData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputOutputTypeData(): void {
    \org\allbinary\logic\io\InputOutputTypeData::jclinit();
}

