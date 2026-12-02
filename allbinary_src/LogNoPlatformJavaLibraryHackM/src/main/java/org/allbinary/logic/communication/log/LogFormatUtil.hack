// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log;

class LogFormatUtil extends \java\lang\Object_ {
    public static bool $jci_LogFormatUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LogFormatUtil) {
            return;
        }
        self::$jci_LogFormatUtil = true;
        self::$instance = (new \org\allbinary\logic\communication\log\LogFormatUtil())->jinit_LogFormatUtil_0();
    }

    public function initFields_LogFormatUtil(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_LogFormatUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogFormatUtil();
        return $this;
    }
    public function get_4(dynamic $className, dynamic $functionName, dynamic $specialMessage, dynamic $exception): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getS_3(dynamic $className, dynamic $functionName, dynamic $specialMessage): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getO_1(dynamic $exception): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_LogFormatUtil(): void {
    \org\allbinary\logic\communication\log\LogFormatUtil::jclinit();
}

