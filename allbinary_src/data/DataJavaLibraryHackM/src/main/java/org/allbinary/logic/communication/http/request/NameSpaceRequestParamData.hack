// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http\request;

class NameSpaceRequestParamData extends \java\lang\Object_ {
    public static bool $jci_NameSpaceRequestParamData = false;
    public static dynamic $NAME = 'NAMESPACE_REQUESTDATA_NAME';
    public static dynamic $VALUE = 'INPUT_VALUE';
    public static dynamic $PROPERTIES = '_PROPERTIES_';
    public static dynamic $SEP = '_DOT_';
    public static dynamic $PROPERTIESSEPARATOR = '_PROPDOT_';
    public static dynamic $DOCUMENT = 'NAMESPACE_REQUESTDATA_DOCUMENT';

    public static function jclinit(): void {
        if (self::$jci_NameSpaceRequestParamData) {
            return;
        }
        self::$jci_NameSpaceRequestParamData = true;
    }

    public function initFields_NameSpaceRequestParamData(): this {
        return $this;
    }
    public function jinit_NameSpaceRequestParamData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NameSpaceRequestParamData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NameSpaceRequestParamData(): void {
    \org\allbinary\logic\communication\http\request\NameSpaceRequestParamData::jclinit();
}

