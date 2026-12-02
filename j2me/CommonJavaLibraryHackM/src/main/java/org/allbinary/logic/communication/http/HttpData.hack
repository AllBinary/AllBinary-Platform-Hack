// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http;

class HttpData extends \java\lang\Object_ {
    public dynamic $EQUALS = null;
    public dynamic $PARAM_SEP = null;
    public dynamic $URL_PARAM_SEP = null;
    public dynamic $URL_LABEL = null;
    public static bool $jci_HttpData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_HttpData) {
            return;
        }
        self::$jci_HttpData = true;
        self::$instance = (new \org\allbinary\logic\communication\http\HttpData())->jinit_HttpData_0();
    }

    public function initFields_HttpData(): this {
        $this->URL_LABEL = 'Url: ';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_HttpData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HttpData();
        $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $this->EQUALS = $commonSeps->EQUALS;
        $this->PARAM_SEP = $commonSeps->AMPERSAND;
        $this->URL_PARAM_SEP = $commonSeps->QUESTION;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_HttpData(): void {
    \org\allbinary\logic\communication\http\HttpData::jclinit();
}

