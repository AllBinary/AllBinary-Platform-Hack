// Generated Code Do Not Modify
namespace org\allbinary\thread;

class PooledThread extends \java\lang\Thread {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $threadObjectUtil = null;
    public dynamic $threadPool = null;
    public dynamic $INTERRUPT_EXCEPTION = null;
    public static bool $jci_PooledThread = false;

    public static function jclinit(): void {
        if (self::$jci_PooledThread) {
            return;
        }
        self::$jci_PooledThread = true;
    }

    public function initFields_PooledThread(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->threadObjectUtil = \org\allbinary\thread\ThreadObjectUtil::getInstance_0();
        $this->INTERRUPT_EXCEPTION = 'Exit InterruptedException';
        return $this;
    }
    public function jinit_PooledThread_1(dynamic $threadPool): this {
        $this->jinit_Thread_1($threadPool->createName_0());
        $this->initFields_PooledThread();
        $this->logUtil->putF_3($this->commonStrings->CONSTRUCTOR, $this, $this->commonStrings->CONSTRUCTOR);
        $this->threadPool = $threadPool;
        return $this;
    }
    public function run_0(): void {
        $this->threadPool->threadStarted_0();
        while (true) {
            $task2 = $this->threadObjectUtil->NULL_PRIORITY_RUNNABLE;
            try {
                $task2 = $this->threadPool->getTask_0();
                $this->threadPool->runningTask = true;
                $this->threadPool->startTask_1($task2);
            } catch (\Throwable $jxN70018) {
                $jcN70018 = \JR::caught($jxN70018);
                if (($jcN70018 is \java\lang\InterruptedException)) {
                    $ex = $jcN70018;
                $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
                $logUtil->putF_3($this->INTERRUPT_EXCEPTION, $this, $this->commonStrings->RUN);
                break;
                } else {
                    throw $jxN70018;
                }
            }
            if ((\JR::same($task2, $this->threadObjectUtil->NULL_PRIORITY_RUNNABLE))) {
                break;
            }
            try {
                $task2->run_0();
                $this->threadPool->completedTask_1($task2);
                $this->threadPool->runningTask = false;
            } catch (\Throwable $jxN70321) {
                $jcN70321 = \JR::caught($jxN70321);
                if (($jcN70321 is \java\lang\Exception)) {
                    $e = $jcN70321;
                $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
                $logUtil->put_4((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->commonStrings->EXCEPTION_LABEL)->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($task2))->toString_0(), $this, $this->commonStrings->RUN, $e);
                } else {
                    throw $jxN70321;
                }
            }
        }
        $this->threadPool->threadStopped_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_PooledThread(): void {
    \org\allbinary\thread\PooledThread::jclinit();
}

