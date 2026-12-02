// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log\config;

class LogConfigData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $DESCRIPTION = null;
    public dynamic $FILE = null;
    public static bool $jci_LogConfigData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LogConfigData) {
            return;
        }
        self::$jci_LogConfigData = true;
        self::$instance = (new \org\allbinary\logic\communication\log\config\LogConfigData())->jinit_LogConfigData_0();
    }

    public function initFields_LogConfigData(): this {
        $this->NAME = 'LOG_CONFIG_NAME';
        $this->DESCRIPTION = 'LOG_CONFIG_DESCRIPTION';
        $this->FILE = 'LOG_CONFIG_FILE';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_LogConfigData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogConfigData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_LogConfigData(): void {
    \org\allbinary\logic\communication\log\config\LogConfigData::jclinit();
}

