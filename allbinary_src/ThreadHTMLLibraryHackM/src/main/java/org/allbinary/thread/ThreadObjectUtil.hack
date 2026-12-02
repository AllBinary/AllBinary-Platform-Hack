// Generated Code Do Not Modify
namespace org\allbinary\thread;

class ThreadObjectUtil extends \java\lang\Object_ {
    public dynamic $NULL_PRIORITY_RUNNABLE = null;
    public static bool $jci_ThreadObjectUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ThreadObjectUtil) {
            return;
        }
        self::$jci_ThreadObjectUtil = true;
        self::$instance = (new \org\allbinary\thread\ThreadObjectUtil())->jinit_ThreadObjectUtil_0();
    }

    public function initFields_ThreadObjectUtil(): this {
        $this->NULL_PRIORITY_RUNNABLE = (new \org\allbinary\thread\NullPriorityRunnable())->jinit_NullPriorityRunnable_0();
        return $this;
    }

    public function jinit_ThreadObjectUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ThreadObjectUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function notifyObject_1(dynamic $anyType): void {
    }
    public function waitObject_1(dynamic $anyType): void {
    }
    public function waitObjectFor_2(dynamic $anyType, int $delay): void {
    }
    public function processThread_1(dynamic $runnable): void {
        $runnable->run_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ThreadObjectUtil(): void {
    \org\allbinary\thread\ThreadObjectUtil::jclinit();
}

