// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http\request;

class RequestData extends \java\lang\Object_ {
    public static bool $jci_RequestData = false;
    public static dynamic $REQUEST = 'REQUESTDATA_REQUEST';
    public static dynamic $PARAMETER = 'REQUESTDATA_PARAMETER';
    public static dynamic $VIEWS = 'REQUESTDATA_VIEWS';
    public static dynamic $VISITORS = 'REQUESTDATA_VISITORS';

    public static function jclinit(): void {
        if (self::$jci_RequestData) {
            return;
        }
        self::$jci_RequestData = true;
    }

    public function initFields_RequestData(): this {
        return $this;
    }
    public function jinit_RequestData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RequestData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_RequestData(): void {
    \org\allbinary\logic\communication\http\request\RequestData::jclinit();
}

