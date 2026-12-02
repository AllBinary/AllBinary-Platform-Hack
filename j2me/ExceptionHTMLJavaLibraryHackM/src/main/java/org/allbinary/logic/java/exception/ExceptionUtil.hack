// Generated Code Do Not Modify
namespace org\allbinary\logic\java\exception;

class ExceptionUtil extends \java\lang\Object_ {
    public dynamic $NONE = null;
    public static bool $jci_ExceptionUtil = false;
    public static dynamic $instance = null;
    public static dynamic $PRETEND_EXCEPTION = null;

    public static function jclinit(): void {
        if (self::$jci_ExceptionUtil) {
            return;
        }
        self::$jci_ExceptionUtil = true;
        self::$instance = (new \org\allbinary\logic\java\exception\ExceptionUtil())->jinit_ExceptionUtil_0();
        self::$PRETEND_EXCEPTION = (new \java\lang\Exception())->jinit_Exception_1('Not Really An Exception');
    }

    public function initFields_ExceptionUtil(): this {
        $this->NONE = 'No Stack Trace';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ExceptionUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ExceptionUtil();
        return $this;
    }
    public function getStackTrace_1(dynamic $e): dynamic {
        $e->printStackTrace_0();
        return $this->NONE;
    }
}

<<__DynamicallyCallable>>
function jclinit_ExceptionUtil(): void {
    \org\allbinary\logic\java\exception\ExceptionUtil::jclinit();
}

