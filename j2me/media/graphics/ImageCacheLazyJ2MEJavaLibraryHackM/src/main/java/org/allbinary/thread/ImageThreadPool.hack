// Generated Code Do Not Modify
namespace org\allbinary\thread;

class ImageThreadPool extends \org\allbinary\thread\ThreadPool {
    public dynamic $logUtil = null;
    public static bool $jci_ImageThreadPool = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageThreadPool) {
            return;
        }
        self::$jci_ImageThreadPool = true;
        self::$instance = (new \org\allbinary\thread\ImageThreadPool())->jinit_ImageThreadPool_3('ImageLoader', 1, \org\allbinary\thread\ThreadPool::$NORMAL_PRIORITY);
    }

    public function initFields_ImageThreadPool(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ImageThreadPool_3(dynamic $poolName, int $numThreads, int $priority): this {
        $this->jinit_ThreadPool_3($poolName, $numThreads, $priority);
        $this->initFields_ImageThreadPool();
        return $this;
    }
    public function runTask_1(dynamic $task): void {
        parent::runTask_1($task);
    }
    public function startTask_1(dynamic $task): void {
    }
    public function completedTask_1(dynamic $task): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageThreadPool(): void {
    \org\allbinary\thread\ImageThreadPool::jclinit();
}

