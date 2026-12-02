// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log;

class LogUtil extends \java\lang\Object_ {
    public dynamic $commonSeps = null;
    public dynamic $logFormatUtil = null;
    public dynamic $LABEL = null;
    public static bool $jci_LogUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LogUtil) {
            return;
        }
        self::$jci_LogUtil = true;
        self::$instance = (new \org\allbinary\logic\communication\log\LogUtil())->jinit_LogUtil_0();
    }

    public function initFields_LogUtil(): this {
        $this->commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $this->logFormatUtil = \org\allbinary\logic\communication\log\LogFormatUtil::getInstance_0();
        $this->LABEL = 'org.allbinary';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_LogUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogUtil();
        return $this;
    }
    public function putL_1(dynamic $log): void {
        $specialMessage = $log->getSpecialMessage_0();
        $anyType = $log->getObject_0();
        $functionName = $log->getFunctionName_0();
        $exception = $log->getThrowable_0();
        $this->put_4($specialMessage, $anyType, $functionName, $exception);
    }
    public function putF_3(dynamic $specialMessage, dynamic $anyType, dynamic $functionName): void {
        $this->put_4($specialMessage, $anyType, $functionName, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT);
    }
    public function putFS_3(dynamic $specialMessage, dynamic $string, dynamic $functionName): void {
        $this->putS_4($specialMessage, $string, $functionName, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT);
    }
    public function put_4(dynamic $specialMessage, dynamic $anyType, dynamic $functionName, dynamic $exception): void {
        $className = $this->LABEL;
        $className = \JR::newString((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\JR::getClass($anyType)->getName_0())->append_1($this->commonSeps->COLON)->append_1(\java\lang\Integer::toHexString_1(\org\allbinary\TsUtil::getInstance_0()->hashCode_1($anyType)))->toString_0());
        $message = $this->logFormatUtil->get_4($className, $functionName, $specialMessage, $exception);
        \org\allbinary\logic\communication\log\android::$util->Log->i_2($this->LABEL, $message);
    }
    public function putS_4(dynamic $specialMessage, dynamic $string, dynamic $functionName, dynamic $exception): void {
        $className = $this->LABEL;
        $className = \JR::newString((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($string)->append_1($this->commonSeps->COLON)->append_1(\java\lang\Integer::toHexString_1(\org\allbinary\TsUtil::getInstance_0()->hashCode_1($string)))->toString_0());
        $message = $this->logFormatUtil->get_4($className, $functionName, $specialMessage, $exception);
        \org\allbinary\logic\communication\log\android::$util->Log->i_2($this->LABEL, $message);
    }
}

<<__DynamicallyCallable>>
function jclinit_LogUtil(): void {
    \org\allbinary\logic\communication\log\LogUtil::jclinit();
}

