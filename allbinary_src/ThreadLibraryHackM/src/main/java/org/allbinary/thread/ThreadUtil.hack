// Generated Code Do Not Modify
namespace org\allbinary\thread;

class ThreadUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $JOIN = null;
    public static bool $jci_ThreadUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ThreadUtil) {
            return;
        }
        self::$jci_ThreadUtil = true;
        self::$instance = (new \org\allbinary\thread\ThreadUtil())->jinit_ThreadUtil_0();
    }

    public function initFields_ThreadUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->JOIN = 'join';
        return $this;
    }

    public function jinit_ThreadUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ThreadUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function isRunning_1(dynamic $thread): bool {
        if ((($thread !== null) && $thread->isAlive_0())) {
            return true;
        } else {
            return false;
        }
    }
    public function join_1(dynamic $thread): void {
        if (\org\allbinary\thread\ThreadUtil::getInstance_0()->isRunning_1($thread)) {
            $this->logUtil->putF_3('Waiting for Thread To Join/End', $this, $this->JOIN);
            $thread->join_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ThreadUtil(): void {
    \org\allbinary\thread\ThreadUtil::jclinit();
}

