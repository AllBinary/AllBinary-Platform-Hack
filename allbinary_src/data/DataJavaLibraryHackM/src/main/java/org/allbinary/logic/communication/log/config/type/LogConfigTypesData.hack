// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log\config\type;

class LogConfigTypesData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $DESCRIPTION = null;
    public static bool $jci_LogConfigTypesData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LogConfigTypesData) {
            return;
        }
        self::$jci_LogConfigTypesData = true;
        self::$instance = (new \org\allbinary\logic\communication\log\config\type\LogConfigTypesData())->jinit_LogConfigTypesData_0();
    }

    public function initFields_LogConfigTypesData(): this {
        $this->NAME = 'LOG_CONFIG_TYPES_NAME';
        $this->DESCRIPTION = 'LOG_CONFIG_TYPES_DESCRIPTION';
        return $this;
    }

    public function jinit_LogConfigTypesData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogConfigTypesData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_LogConfigTypesData(): void {
    \org\allbinary\logic\communication\log\config\type\LogConfigTypesData::jclinit();
}

