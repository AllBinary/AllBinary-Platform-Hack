// Generated Code Do Not Modify
namespace org\allbinary\business\error;

class ErrorData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $TEXT = null;
    public static bool $jci_ErrorData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ErrorData) {
            return;
        }
        self::$jci_ErrorData = true;
        self::$instance = (new \org\allbinary\business\error\ErrorData())->jinit_ErrorData_0();
    }

    public function initFields_ErrorData(): this {
        $this->NAME = 'ERROR_NAME';
        $this->TEXT = 'ERROR_TEXT';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ErrorData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ErrorData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ErrorData(): void {
    \org\allbinary\business\error\ErrorData::jclinit();
}

