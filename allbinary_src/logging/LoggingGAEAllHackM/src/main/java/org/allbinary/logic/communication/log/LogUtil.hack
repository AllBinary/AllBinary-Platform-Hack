// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log;

class LogUtil extends \java\lang\Object_ {
    public dynamic $logger = null;
    public dynamic $logFormatUtil = null;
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
        $this->logger = \java\util\logging\Logger::getLogger_1(\JR::classOf('\org\allbinary\logic\communication\log\LogUtil')->getName_0());
        $this->logFormatUtil = \org\allbinary\logic\communication\log\LogFormatUtil::getInstance_0();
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
    public function putFS_3(dynamic $specialMessage, dynamic $className, dynamic $functionName): void {
        $this->putS_4($specialMessage, $className, $functionName, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT);
    }
    public function put_4(dynamic $specialMessage, dynamic $anyType, dynamic $functionName, dynamic $exception): void {
        try {
            $className = \org\allbinary\string\CommonStrings::getInstance_0()->EMPTY;
            $clazz = \JR::getClass($anyType);
            if (($clazz->getName_0() !== null)) {
                $className = $clazz->getName_0();
            }
            $message = $this->logFormatUtil->getS_3($className, $functionName, $specialMessage);
            if (($exception !== null)) {
                $this->logger->log_3(\java\util\logging\Level::$SEVERE, $message, $exception);
            } else {
                $this->logger->log_2(\java\util\logging\Level::$INFO, $message);
            }
        } catch (\Throwable $jxN70067) {
            $jcN70067 = \JR::caught($jxN70067);
            if (($jcN70067 is \java\lang\Exception)) {
                $e = $jcN70067;
            } else {
                throw $jxN70067;
            }
        }
    }
    public function putS_4(dynamic $specialMessage, dynamic $className, dynamic $functionName, dynamic $exception): void {
        try {
            $message = $this->logFormatUtil->getS_3($className, $functionName, $specialMessage);
            if (($exception !== null)) {
                $this->logger->log_3(\java\util\logging\Level::$SEVERE, $message, $exception);
            } else {
                $this->logger->log_2(\java\util\logging\Level::$INFO, $message);
            }
        } catch (\Throwable $jxN70637) {
            $jcN70637 = \JR::caught($jxN70637);
            if (($jcN70637 is \java\lang\Exception)) {
                $e = $jcN70637;
            } else {
                throw $jxN70637;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LogUtil(): void {
    \org\allbinary\logic\communication\log\LogUtil::jclinit();
}

