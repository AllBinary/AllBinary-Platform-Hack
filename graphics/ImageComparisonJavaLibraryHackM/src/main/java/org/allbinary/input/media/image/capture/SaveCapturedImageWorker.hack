// Generated Code Do Not Modify
namespace org\allbinary\input\media\image\capture;

class SaveCapturedImageWorker extends \org\allbinary\logic\util\event\handler\BasicEventHandler implements \org\allbinary\input\media\image\capture\CapturedImageWorkerResultsListener {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public bool $running = false;
    public dynamic $capturedImageWorkerResultsEventVector = null;
    public static bool $jci_SaveCapturedImageWorker = false;

    public static function jclinit(): void {
        if (self::$jci_SaveCapturedImageWorker) {
            return;
        }
        self::$jci_SaveCapturedImageWorker = true;
    }

    public function initFields_SaveCapturedImageWorker(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->capturedImageWorkerResultsEventVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_SaveCapturedImageWorker_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_SaveCapturedImageWorker();
        return $this;
    }
    public function isRunning_0(): bool {
        return $this->running;
    }
    public function setRunning_1(bool $running): void {
        $this->running = $running;
    }
    public function onCaptureEvent_1(dynamic $capturedImageEvent): void {
        $this->capturedImageWorkerResultsEventVector->add_1($capturedImageEvent);
        $this->run_0();
    }
    public function onEvent_1(dynamic $allBinaryEventObject): void {
        $this->onCaptureEvent_1($allBinaryEventObject);
    }
    public function run_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->RUN);
            $this->setRunning_1(true);
            $timeHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(1000);
            $timeHelper->setStartTimeTNT_0();
            $capturedImageWorkerResultsEvent = ($this->capturedImageWorkerResultsEventVector->get_1(0));
            $screenBufferedImage = $capturedImageWorkerResultsEvent->getBufferedImage_0();
            (new \org\allbinary\input\media\image\capture\CapturedImageInputOutput())->jinit_CapturedImageInputOutput_0()->save_2($screenBufferedImage, $capturedImageWorkerResultsEvent->getFrame_0());
            $this->capturedImageWorkerResultsEventVector->remove_1($capturedImageWorkerResultsEvent);
            $this->logUtil->putF_3((\JR::s(\org\allbinary\string\CommonLabels::getInstance_0()->ELAPSED) . ($timeHelper->getElapsedTNT_0())), $this, $this->commonStrings->RUN);
            $this->setRunning_1(false);
            $this->logUtil->putF_3($this->commonStrings->END, $this, $this->commonStrings->RUN);
        } catch (\Throwable $jxN69820) {
            $jcN69820 = \JR::caught($jxN69820);
            if (($jcN69820 is \java\lang\Exception)) {
                $e = $jcN69820;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->RUN, $e);
            } else {
                throw $jxN69820;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_SaveCapturedImageWorker(): void {
    \org\allbinary\input\media\image\capture\SaveCapturedImageWorker::jclinit();
}

