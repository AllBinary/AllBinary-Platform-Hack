// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http\request;

class MultipartRequestParamsData extends \java\lang\Object_ {
    public static bool $jci_MultipartRequestParamsData = false;
    public static dynamic $HASHMAP = 'MULTIPART_REQUEST_HASHMAP';

    public static function jclinit(): void {
        if (self::$jci_MultipartRequestParamsData) {
            return;
        }
        self::$jci_MultipartRequestParamsData = true;
    }

    public function initFields_MultipartRequestParamsData(): this {
        return $this;
    }
    public function jinit_MultipartRequestParamsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MultipartRequestParamsData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_MultipartRequestParamsData(): void {
    \org\allbinary\logic\communication\http\request\MultipartRequestParamsData::jclinit();
}

