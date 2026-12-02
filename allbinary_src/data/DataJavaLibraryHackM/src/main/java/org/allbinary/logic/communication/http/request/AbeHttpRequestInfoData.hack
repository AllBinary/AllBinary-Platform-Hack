// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http\request;

class AbeHttpRequestInfoData extends \java\lang\Object_ {
    public dynamic $HTTP_USER_AGENT = null;
    public dynamic $REMOTE_ADDRESS = null;
    public dynamic $REMOTE_HOST = null;
    public dynamic $REMOTE_HOST_BY_ADDRESS = null;
    public dynamic $REMOTE_PORT = null;
    public dynamic $REQUEST_FILE_PATH = null;
    public static bool $jci_AbeHttpRequestInfoData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AbeHttpRequestInfoData) {
            return;
        }
        self::$jci_AbeHttpRequestInfoData = true;
        self::$instance = (new \org\allbinary\logic\communication\http\request\AbeHttpRequestInfoData())->jinit_AbeHttpRequestInfoData_0();
    }

    public function initFields_AbeHttpRequestInfoData(): this {
        $this->HTTP_USER_AGENT = 'HTTP_USER_AGENT';
        $this->REMOTE_ADDRESS = 'REMOTE_ADDRESS';
        $this->REMOTE_HOST = 'REMOTE_HOST';
        $this->REMOTE_HOST_BY_ADDRESS = 'REMOTE_HOST_BY_ADDRESS';
        $this->REMOTE_PORT = 'REMOTE_PORT';
        $this->REQUEST_FILE_PATH = 'REQUEST_FILE_PATH';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_AbeHttpRequestInfoData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbeHttpRequestInfoData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbeHttpRequestInfoData(): void {
    \org\allbinary\logic\communication\http\request\AbeHttpRequestInfoData::jclinit();
}

