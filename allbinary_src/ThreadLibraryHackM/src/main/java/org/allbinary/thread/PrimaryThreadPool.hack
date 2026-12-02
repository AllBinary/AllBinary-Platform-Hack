// Generated Code Do Not Modify
namespace org\allbinary\thread;

class PrimaryThreadPool extends \org\allbinary\thread\ThreadPool {
    public static bool $jci_PrimaryThreadPool = false;
    public static dynamic $THREAD_POOL = null;

    public static function jclinit(): void {
        if (self::$jci_PrimaryThreadPool) {
            return;
        }
        self::$jci_PrimaryThreadPool = true;
        self::$THREAD_POOL = (new \org\allbinary\thread\ThreadPool())->jinit_ThreadPool_3('Primary', 1, \org\allbinary\thread\ThreadPool::$NORMAL_PRIORITY);
    }

    public function initFields_PrimaryThreadPool(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$THREAD_POOL;
    }
    public function jinit_PrimaryThreadPool_3(dynamic $poolName, int $numThreads, int $priority): this {
        $this->jinit_ThreadPool_3($poolName, $numThreads, $priority);
        $this->initFields_PrimaryThreadPool();
        return $this;
    }
    public function runTask_1(dynamic $task): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($task))->appendlong_1(\java\lang\System::currentTimeMillis_0())->toString_0(), $this, $this->threadPoolStrings->ADD_TASK);
        parent::runTask_1($task);
    }
    public function startTask_1(dynamic $task): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->threadPoolStrings->START_TASK)->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($task))->toString_0(), $this, $this->commonStrings->RUN);
    }
    public function completedTask_1(dynamic $task): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->threadPoolStrings->COMPLETE_TASK)->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($task))->toString_0(), $this, $this->commonStrings->RUN);
    }
}

<<__DynamicallyCallable>>
function jclinit_PrimaryThreadPool(): void {
    \org\allbinary\thread\PrimaryThreadPool::jclinit();
}

