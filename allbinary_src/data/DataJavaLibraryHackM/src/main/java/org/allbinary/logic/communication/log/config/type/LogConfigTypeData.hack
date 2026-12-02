// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log\config\type;

class LogConfigTypeData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $DESCRIPTION = null;
    public static bool $jci_LogConfigTypeData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LogConfigTypeData) {
            return;
        }
        self::$jci_LogConfigTypeData = true;
        self::$instance = (new \org\allbinary\logic\communication\log\config\type\LogConfigTypeData())->jinit_LogConfigTypeData_0();
    }

    public function initFields_LogConfigTypeData(): this {
        $this->NAME = 'LOG_CONFIG_TYPE_NAME';
        $this->DESCRIPTION = 'LOG_CONFIG_TYPE_DESCRIPTION';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_LogConfigTypeData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogConfigTypeData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_LogConfigTypeData(): void {
    \org\allbinary\logic\communication\log\config\type\LogConfigTypeData::jclinit();
}

