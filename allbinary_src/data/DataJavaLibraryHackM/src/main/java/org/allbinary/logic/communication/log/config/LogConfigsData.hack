// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log\config;

class LogConfigsData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public static bool $jci_LogConfigsData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LogConfigsData) {
            return;
        }
        self::$jci_LogConfigsData = true;
        self::$instance = (new \org\allbinary\logic\communication\log\config\LogConfigsData())->jinit_LogConfigsData_0();
    }

    public function initFields_LogConfigsData(): this {
        $this->NAME = 'LOG_CONFIGS_NAME';
        return $this;
    }

    public function jinit_LogConfigsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogConfigsData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_LogConfigsData(): void {
    \org\allbinary\logic\communication\log\config\LogConfigsData::jclinit();
}

