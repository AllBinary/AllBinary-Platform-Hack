// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log;

class PreLogUtil extends \java\lang\Object_ {
    public static bool $jci_PreLogUtil = false;
    public static dynamic $LOG_SUCCESS = 'org.allbinary: ';

    public static function jclinit(): void {
        if (self::$jci_PreLogUtil) {
            return;
        }
        self::$jci_PreLogUtil = true;
    }

    public function initFields_PreLogUtil(): this {
        return $this;
    }
    public function jinit_PreLogUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PreLogUtil();
        return $this;
    }
    public static function put_3(dynamic $specialMessage, dynamic $anyType, dynamic $functionName): void {
        \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($specialMessage, $anyType, $functionName, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT);
    }
    public static function putOE_4(dynamic $specialMessage, dynamic $anyType, dynamic $functionName, dynamic $exception): void {
        $className = \org\allbinary\string\CommonStrings::getInstance_0()->EMPTY;
        if ((\JR::getClass($anyType)->getName_0() !== null)) {
            $className = \JR::newString(\JR::getClass($anyType)->getName_0());
        }
        $message = \org\allbinary\logic\communication\log\LogFormatUtil::getInstance_0()->get_4($className, $functionName, $specialMessage, $exception);
        \java\lang\System::$out->print_1(self::$LOG_SUCCESS);
        \java\lang\System::$out->println_1($message);
    }
    public static function putS_3(dynamic $specialMessage, dynamic $className, dynamic $functionName): void {
        \org\allbinary\logic\communication\log\PreLogUtil::putSE_4($specialMessage, $className, $functionName, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT);
    }
    public static function putSE_4(dynamic $specialMessage, dynamic $className, dynamic $functionName, dynamic $exception): void {
        $message = \org\allbinary\logic\communication\log\LogFormatUtil::getInstance_0()->get_4($className, $functionName, $specialMessage, $exception);
        \java\lang\System::$out->print_1(self::$LOG_SUCCESS);
        \java\lang\System::$out->println_1($message);
    }
    public static function getClassName_1(dynamic $anyType): dynamic {
        return \JR::getClass($anyType)->getName_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_PreLogUtil(): void {
    \org\allbinary\logic\communication\log\PreLogUtil::jclinit();
}

