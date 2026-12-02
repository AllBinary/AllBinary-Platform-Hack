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
    public static function getInstance_4(dynamic $specialMessage, dynamic $anyType, dynamic $functionName, dynamic $exception): dynamic {
        return (new \org\allbinary\logic\communication\log\Log())->jinit_Log_4($specialMessage, $anyType, $functionName, $exception);
    }
    public static function getInstanceF_3(dynamic $specialMessage, dynamic $anyType, dynamic $functionName): dynamic {
        return null;
    }
    public static function getInstanceSE_4(dynamic $specialMessage, dynamic $className, dynamic $functionName, dynamic $exception): dynamic {
        return \org\allbinary\logic\communication\log\LogFactory::getInstance_4($specialMessage, $className, $functionName, $exception);
    }
}

<<__DynamicallyCallable>>
function jclinit_LogFactory(): void {
    \org\allbinary\logic\communication\log\LogFactory::jclinit();
}

