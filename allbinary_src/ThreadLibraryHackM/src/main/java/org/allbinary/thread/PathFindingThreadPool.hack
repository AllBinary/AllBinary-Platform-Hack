// Generated Code Do Not Modify
namespace org\allbinary\thread;

class PathFindingThreadPool extends \org\allbinary\thread\ThreadPool {
    public static bool $jci_PathFindingThreadPool = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PathFindingThreadPool) {
            return;
        }
        self::$jci_PathFindingThreadPool = true;
        self::$instance = (new \org\allbinary\thread\PathFindingThreadPool())->jinit_PathFindingThreadPool_3('PathFinding', 1, 1);
    }

    public function initFields_PathFindingThreadPool(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_PathFindingThreadPool_3(dynamic $poolName, int $numThreads, int $priority): this {
        $this->jinit_ThreadPool_3($poolName, $numThreads, \org\allbinary\thread\ThreadPool::$NORMAL_PRIORITY);
        $this->initFields_PathFindingThreadPool();
        return $this;
    }
    public function runTaskWithPriority_1(dynamic $task): void {
        parent::runTaskWithPriority_1($task);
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
function jclinit_PathFindingThreadPool(): void {
    \org\allbinary\thread\PathFindingThreadPool::jclinit();
}

