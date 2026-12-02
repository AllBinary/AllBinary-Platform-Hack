// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log;

class LogFactory extends \java\lang\Object_ {
    public static bool $jci_LogFactory = false;
    public static dynamic $LOG = null;

    public static function jclinit(): void {
        if (self::$jci_LogFactory) {
            return;
        }
        self::$jci_LogFactory = true;
        self::$LOG = (new \org\allbinary\logic\communication\log\Log())->jinit_Log_4(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT);
    }

    public function initFields_LogFactory(): this {
        return $this;
    }

    public function jinit_LogFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogFactory();
        return $this;
    }
    public static function getInstance_4(dynamic $specialMessage, dynamic $anyType, dynamic $functionName, dynamic $exception): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public static function getInstanceF_3(dynamic $specialMessage, dynamic $anyType, dynamic $functionName): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_LogFactory(): void {
    \org\allbinary\logic\communication\log\LogFactory::jclinit();
}

