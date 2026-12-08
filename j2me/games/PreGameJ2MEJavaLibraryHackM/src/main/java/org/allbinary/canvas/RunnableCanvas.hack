// Generated Code Do Not Modify
namespace org\allbinary\canvas;

class RunnableCanvas extends \org\allbinary\graphics\displayable\MyCanvas implements \org\allbinary\thread\RunnableInterface {
    public dynamic $nullUtil = null;
    public dynamic $stdUtil = null;
    public dynamic $systemWrapper = null;
    public dynamic $tsUtil = null;
    public dynamic $thread = null;
    public dynamic $currentThread = null;
    public bool $running = false;
    public dynamic $loopTimeHelper = null;
    public dynamic $runnableCanvasRefreshHelper = null;
    public dynamic $commonLabels = null;
    public dynamic $threadObjectUtil = null;
    public dynamic $SET_RUNNING = null;
    public dynamic $IS_RUNNING = null;
    public dynamic $THREAD = null;
    public dynamic $NOT_EQUAL = null;
    public dynamic $PAUSE_SLEEP = null;
    public dynamic $START_PAUSE = null;
    public dynamic $END_PAUSE = null;
    public dynamic $PROCESS_LOOP_SLEEP = null;
    public int $pauseWait = 0;
    public bool $notified = false;
    public static bool $jci_RunnableCanvas = false;

    public static function jclinit(): void {
        if (self::$jci_RunnableCanvas) {
            return;
        }
        self::$jci_RunnableCanvas = true;
    }

    public function initFields_RunnableCanvas(): this {
        $this->nullUtil = \org\allbinary\logic\NullUtil::getInstance_0();
        $this->stdUtil = \org\allbinary\logic\StdUtil::getInstance_0();
        $this->systemWrapper = \org\allbinary\logic\ABSystemWrapper::getInstance_0();
        $this->tsUtil = \org\allbinary\TsUtil::getInstance_0();
        $this->thread = \org\allbinary\thread\NullThread::$NULL_THREAD;
        $this->currentThread = \org\allbinary\thread\NullThread::$NULL_THREAD;
        $this->loopTimeHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(\org\allbinary\game\displayable\canvas\NullWaitGameRunnable::getInstance_0()->WAIT);
        $this->runnableCanvasRefreshHelper = \org\allbinary\canvas\Processor::getInstance_0();
        $this->commonLabels = \org\allbinary\string\CommonLabels::getInstance_0();
        $this->threadObjectUtil = \org\allbinary\thread\ThreadObjectUtil::getInstance_0();
        $this->SET_RUNNING = 'setRunning';
        $this->IS_RUNNING = 'isRunning';
        $this->THREAD = 'Thread: ';
        $this->NOT_EQUAL = ' != ';
        $this->PAUSE_SLEEP = 'pause sleep';
        $this->START_PAUSE = 'start pause - game thread sleep at: ';
        $this->END_PAUSE = 'end pause - game thread sleep at: ';
        $this->PROCESS_LOOP_SLEEP = 'processLoopSleep';
        $this->pauseWait = 0;
        $this->notified = false;
        return $this;
    }
    public function jinit_RunnableCanvas_3(dynamic $commandListener, dynamic $childNameList, bool $hasParam): this {
        $this->jinit_MyCanvas_2(\org\allbinary\string\CommonStrings::getInstance_0()->UNKNOWN, $childNameList);
        $this->initFields_RunnableCanvas();
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('RunnableCanvas delay: ')->appendint_1($this->loopTimeHelper->delay)->toString_0(), $this, $this->commonStrings->CONSTRUCTOR);
        $this->runnableCanvasRefreshHelper = (new \org\allbinary\canvas\RunnableCanvasRefreshHelper())->jinit_RunnableCanvasRefreshHelper_1($this);
        if (($commandListener !== null)) {
            $this->initCommands_1($commandListener);
        } else if ($hasParam) {
            $this->logUtil->putF_3('commandListener was null', $this, 'initCommands');
        }
        return $this;
    }
    public function initCommands_1(dynamic $cmdListener): void {
        $this->logUtil->putF_3($this->commonStrings->NOT_IMPLEMENTED, $this, 'initCommands');
    }
    public function isMainCanvas_0(): bool {
        if (($this->getCustomCommandListener_0() !== null)) {
            return true;
        } else {
            return false;
        }
    }
    public function setThread_1(dynamic $thread): void {
        $this->thread = $thread;
    }
    public function setRunning_1(bool $running): void {
        $this->running = $running;
        if ((!$this->running)) {
            $this->thread = \org\allbinary\thread\NullThread::$NULL_THREAD;
            {
                $this->threadObjectUtil->notifyObject_1($this);
            }
        }
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->IS_RUNNING)->appendboolean_1($this->running)->toString_0(), $this, $this->SET_RUNNING);
    }
    public function isRunning_0(): bool {
        if (($this->thread === $this->currentThread)) {
            return $this->running;
        } else {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->THREAD);
            if (($this->thread !== null)) {
                $stringBuffer->append_1($this->thread->toString_0());
            }
            $stringBuffer->append_1($this->NOT_EQUAL);
            if (($this->currentThread !== null)) {
                $stringBuffer->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($this->currentThread));
            }
            $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->IS_RUNNING);
            return false;
        }
    }
    public function getLoopTimeHelperP_0(): dynamic {
        return $this->loopTimeHelper;
    }
    public function setWait_1(int $wait): void {
        $this->loopTimeHelper->delay = $wait;
        $this->pauseWait = \JR::lmul($wait, 3);
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('setWait - delay: ')->appendint_1($this->loopTimeHelper->delay)->toString_0(), $this, $this->commonStrings->CONSTRUCTOR);
    }
    public function getWait_0(): int {
        return $this->loopTimeHelper->delay;
    }
    public function setCurrentThread_0(): void {
        $this->currentThread = \java\lang\Thread::currentThread_0();
    }
    public function setCurrentThreadFake_0(): void {
        $this->currentThread = $this->thread;
    }
    public function showNotify_0(): void {
        try {
            $this->stopWaiting_0();
        } catch (\Throwable $jxN80315) {
            $jcN80315 = \JR::caught($jxN80315);
            if (($jcN80315 is \java\lang\Exception)) {
                $e = $jcN80315;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'showNotify', $e);
            } else {
                throw $jxN80315;
            }
        }
    }
    public function stopWaiting_0(): void {
        $this->notified = true;
        {
            $this->threadObjectUtil->notifyObject_1($this);
        }
        $this->repaint_0();
    }
    public function waitOnNotify_1_long(int $wait): void {
        if ((!$this->notified)) {
            if (($wait > 0)) {
                $this->threadObjectUtil->waitObjectFor_2($this, $wait);
            } else {
                $this->threadObjectUtil->waitObject_1($this);
            }
        }
    }
    public function processSleep_0(): void {
        \java\lang\Thread::sleep_1($this->pauseWait);
    }
    public function isPausable_0(): bool {
        return false;
    }
    public function processGameSleep_1(int $sleep): void {
        \java\lang\Thread::sleep_1($sleep);
    }
    public function processLoopSleep_0(): void {
        $this->runnableCanvasRefreshHelper->process_0();
        if ($this->isPaused_0()) {
            $stringMaker = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if (($this->isRunning_0() && (!$this->isSingleThread_0()))) {
                $stringMaker->delete_2(0, $stringMaker->length_0());
                $currentTimeMillis = $this->systemWrapper->currentTimeMillis_0();
                $this->logUtil->putF_3($stringMaker->append_1($this->START_PAUSE)->appendlong_1($currentTimeMillis)->append_1($this->PAUSE_SLEEP)->appendlong_1($this->pauseWait)->toString_0(), $this, $this->PROCESS_LOOP_SLEEP);
                while ((($this->isPaused_0() && $this->isRunning_0()) && (!$this->isSingleThread_0()))) {
                    $this->processSleep_0();
                    if ((!$this->isPausable_0())) {
                        $stringMaker->delete_2(0, $stringMaker->length_0());
                        $this->logUtil->putF_3($stringMaker->append_1($this->END_PAUSE)->appendlong_1($currentTimeMillis)->toString_0(), $this, $this->PROCESS_LOOP_SLEEP);
                        return;
                    }
                }
            }
        }
        $elapsedTime = $this->loopTimeHelper->getElapsedTNT_0();
        $wait = $this->loopTimeHelper->delay;
        if (($elapsedTime > $wait)) {
            $elapsedTime = $wait;
        } else {
            $this->processGameSleep_1(\JR::lsub($wait, $elapsedTime));
        }
    }
    public function isSingleThread_0(): bool {
        return false;
    }
    public function run_0(): void {
        $this->setCurrentThread_0();
    }
    public function end2_0(): void {
    }
    public function getType_0(): int {
        return -1;
    }
    public function waitOnNotify_1_int(int $a1): void {
        (new \ReflectionMethod(parent::class, 'waitOnNotify_1'))->invoke($this, $a1);
    }
    public function waitOnNotify_1(int $a1): void {
        if (\JR::isInt($a1)) {
            $this->waitOnNotify_1_long($a1); return;
        }
        if (\JR::isInt($a1)) {
            $this->waitOnNotify_1_int($a1); return;
        }
        $this->waitOnNotify_1_long($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_RunnableCanvas(): void {
    \org\allbinary\canvas\RunnableCanvas::jclinit();
}

