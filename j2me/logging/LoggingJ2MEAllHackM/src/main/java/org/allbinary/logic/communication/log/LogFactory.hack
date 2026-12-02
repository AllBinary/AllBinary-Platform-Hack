// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log;

class LogFactory extends \java\lang\Object_ {
    public static bool $jci_LogFactory = false;

    public static function jclinit(): void {
        if (self::$jci_LogFactory) {
            return;
        }
        self::$jci_LogFactory = true;
    }

    public function initFields_LogFactory(): this {
        return $this;
    }

    public function jinit_LogFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogFactory();
        return $this;
    }
    public static function getInstanceD_0(): dynamic {
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $nullUtil = \org\allbinary\logic\NullUtil::getInstance_0();
        return (new \org\allbinary\logic\communication\log\Log())->jinit_Log_4($stringUtil->EMPTY_STRING, $nullUtil->NULL_OBJECT, $stringUtil->EMPTY_STRING, $nullUtil->NULL_OBJECT);
    }
    public static function getInstanceNoF_3(dynamic $specialMessage, dynamic $anyType, dynamic $exception): dynamic {
        return (new \org\allbinary\logic\communication\log\Log())->jinit_Log_4($specialMessage, $anyType, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, $exception);
    }
    public static function getInstance_4(dynamic $specialMessage, dynamic $anyType, dynamic $functionName, dynamic $exception): dynamic {
        return (new \org\allbinary\logic\communication\log\Log())->jinit_Log_4($specialMessage, $anyType, $functionName, $exception);
    }
    public static function getInstanceF_3(dynamic $specialMessage, dynamic $anyType, dynamic $functionName): dynamic {
        $nullUtil = \org\allbinary\logic\NullUtil::getInstance_0();
        return (new \org\allbinary\logic\communication\log\Log())->jinit_Log_4($specialMessage, $anyType, $functionName, $nullUtil->NULL_OBJECT);
    }
}

<<__DynamicallyCallable>>
function jclinit_LogFactory(): void {
    \org\allbinary\logic\communication\log\LogFactory::jclinit();
}

