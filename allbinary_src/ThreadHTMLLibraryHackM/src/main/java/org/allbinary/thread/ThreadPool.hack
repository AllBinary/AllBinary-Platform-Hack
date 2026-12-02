// Generated Code Do Not Modify
namespace org\allbinary\thread;

class ThreadPool extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $NULL_RUNNABLE = null;
    public dynamic $threadPoolStrings = null;
    public dynamic $threadObjectUtil = null;
    public bool $isAlive = false;
    public dynamic $taskQueue = null;
    public int $numThreads = 0;
    public bool $runningTask = false;
    public dynamic $currentPriorityRunnable = null;
    public static bool $jci_ThreadPool = false;
    public static int $NORMAL_PRIORITY = 5;

    public static function jclinit(): void {
        if (self::$jci_ThreadPool) {
            return;
        }
        self::$jci_ThreadPool = true;
    }

    public function initFields_ThreadPool(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->NULL_RUNNABLE = \org\allbinary\thread\NullRunnable::getInstance_0();
        $this->threadPoolStrings = \org\allbinary\thread\ThreadPoolStrings::getInstance_0();
        $this->threadObjectUtil = \org\allbinary\thread\ThreadObjectUtil::getInstance_0();
        $this->taskQueue = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->currentPriorityRunnable = $this->threadObjectUtil->NULL_PRIORITY_RUNNABLE;
        return $this;
    }
    public function jinit_ThreadPool_3(dynamic $poolName, int $numThreads, int $priority): this {
        $this->jinit_Object_0();
        $this->initFields_ThreadPool();
        return $this;
    }
    public function runAPriorityTask_0(): void {
        if ((!$this->currentPriorityRunnable->isDone_0())) {
            $this->currentPriorityRunnable->run_0();
        } else {
            $runnable = $this->getTask_0();
            if (($runnable === $this->NULL_RUNNABLE)) {
                return;
            }
            $this->currentPriorityRunnable = $runnable;
            if ((!((\JR::same($this->currentPriorityRunnable, $this->threadObjectUtil->NULL_PRIORITY_RUNNABLE))))) {
                $this->currentPriorityRunnable->reset_0();
                $this->currentPriorityRunnable->run_0();
            }
        }
    }
    public function runATask_0(): void {
        $runnable = $this->getTask_0();
        if (($runnable !== null)) {
            $runnable->run_0();
        }
    }
    public function init_0(): void {
        if ((!$this->isAlive)) {
            $this->isAlive = true;
            $this->taskQueue = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        }
    }
    public function runTaskWithPriority_1(dynamic $task): void {
        if ((!$this->isAlive)) {
            $this->init_0();
        }
        if (($task !== null)) {
            $size = $this->taskQueue->size_0();
            $runnable = \JR::nul();
            $lowerPriorityRunnable = $this->threadObjectUtil->NULL_PRIORITY_RUNNABLE;
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $runnable = $this->taskQueue->get_1($index);
                if (($runnable->getPriority_0() > $task->getPriority_0())) {
                    $lowerPriorityRunnable = $runnable;
                    break;
                }
            }
            if ((\JR::same($lowerPriorityRunnable, $this->threadObjectUtil->NULL_PRIORITY_RUNNABLE))) {
                $this->taskQueue->add_1($task);
            } else {
                $index = $this->taskQueue->indexOf_1($lowerPriorityRunnable);
                $this->taskQueue->addAt_2($index, $task);
            }
        }
    }
    public function runTask_1(dynamic $task): void {
        if ((!$this->isAlive)) {
            $this->init_0();
        }
        if (($task !== null)) {
            $this->taskQueue->add_1($task);
        }
    }
    public function getTask_0(): dynamic {
        if ($this->taskQueue->isEmpty_0()) {
            return $this->NULL_RUNNABLE;
        }
        return $this->taskQueue->removeAt_1(0);
    }
    public function clear_0(): void {
        $this->taskQueue->clear_0();
    }
    public function close_0(): void {
        if ($this->isAlive) {
            $this->isAlive = false;
            $this->taskQueue->clear_0();
            $this->currentPriorityRunnable = $this->threadObjectUtil->NULL_PRIORITY_RUNNABLE;
        }
    }
    public function join_0(): void {
        $this->isAlive = false;
        $this->taskQueue->clear_0();
        $this->currentPriorityRunnable = $this->threadObjectUtil->NULL_PRIORITY_RUNNABLE;
    }
    public function isBusy_0(): bool {
        if ((!$this->isAlive)) {
            return false;
        }
        if (($this->taskQueue->size_0() > 0)) {
            return true;
        }
        if ($this->runningTask) {
            return true;
        }
        return false;
    }
    public function threadStarted_0(): void {
    }
    public function threadStopped_0(): void {
        if (($this->numThreads == 1)) {
            $this->isAlive = false;
            $this->taskQueue->clear_0();
            $this->currentPriorityRunnable = $this->threadObjectUtil->NULL_PRIORITY_RUNNABLE;
        }
    }
    public function startTask_1(dynamic $task): void {
    }
    public function completedTask_1(dynamic $task): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ThreadPool(): void {
    \org\allbinary\thread\ThreadPool::jclinit();
}

