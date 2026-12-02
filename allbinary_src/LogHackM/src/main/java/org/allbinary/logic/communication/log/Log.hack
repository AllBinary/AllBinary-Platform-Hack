// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log;

class Log extends \java\lang\Object_ {
    public dynamic $logFormatUtil = null;
    public dynamic $specialMessage = null;
    public dynamic $anyType = null;
    public dynamic $functionName = null;
    public dynamic $exception = null;
    public static bool $jci_Log = false;

    public static function jclinit(): void {
        if (self::$jci_Log) {
            return;
        }
        self::$jci_Log = true;
    }

    public function initFields_Log(): this {
        $this->logFormatUtil = \org\allbinary\logic\communication\log\LogFormatUtil::getInstance_0();
        return $this;
    }
    public function jinit_Log_4(dynamic $specialMessage, dynamic $anyType, dynamic $functionName, dynamic $exception): this {
        $this->jinit_Object_0();
        $this->initFields_Log();
        $this->specialMessage = $specialMessage;
        $this->anyType = $anyType;
        $this->functionName = $functionName;
        $this->exception = $exception;
        return $this;
    }
    public function getSpecialMessage_0(): dynamic {
        return $this->specialMessage;
    }
    public function getObject_0(): dynamic {
        return $this->anyType;
    }
    public function getFunctionName_0(): dynamic {
        return $this->functionName;
    }
    public function getThrowable_0(): dynamic {
        return $this->exception;
    }
    public function toString_0(): dynamic {
        $className = \org\allbinary\string\CommonStrings::getInstance_0()->EMPTY;
        $clazz = \JR::getClass($this->anyType);
        if (($clazz->getName_0() !== null)) {
            $className = $clazz->getName_0();
        }
        return $this->logFormatUtil->get_4($className, $this->functionName, $this->specialMessage, $this->exception);
    }
}

<<__DynamicallyCallable>>
function jclinit_Log(): void {
    \org\allbinary\logic\communication\log\Log::jclinit();
}

