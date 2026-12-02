// Generated Code Do Not Modify
namespace org\allbinary\media\image\search;

class ImageComparisonSearchWorker extends \org\allbinary\logic\util\event\handler\BasicEventHandler implements \org\allbinary\media\image\comparison\ImageComparisonResultsListener {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $imageComparisonInfoVector = null;
    public int $index = 0;
    public bool $running = false;
    public dynamic $imageSearchConstraintsInterface = null;
    public static bool $jci_ImageComparisonSearchWorker = false;

    public static function jclinit(): void {
        if (self::$jci_ImageComparisonSearchWorker) {
            return;
        }
        self::$jci_ImageComparisonSearchWorker = true;
    }

    public function initFields_ImageComparisonSearchWorker(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_ImageComparisonSearchWorker_1(dynamic $imageSearchConstraintsInterface): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_ImageComparisonSearchWorker();
        $this->imageComparisonInfoVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->imageSearchConstraintsInterface = $imageSearchConstraintsInterface;
        return $this;
    }
    public function onImageComparisonResultsEvent_1(dynamic $imageComparisonResultsEvent): void {
        $this->imageComparisonInfoVector->add_1($imageComparisonResultsEvent->getImageComparisonResult_0());
        $this->run_0();
    }
    public function onEvent_1(dynamic $allBinaryEventObject): void {
        $this->onImageComparisonResultsEvent_1($allBinaryEventObject);
    }
    public function isRunning_0(): bool {
        return $this->running;
    }
    public function setRunning_1(bool $running): void {
        $this->running = $running;
    }
    public function run_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->RUN);
            $this->setRunning_1(true);
            $timeHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(1000);
            $timeHelper->setStartTimeTNT_0();
            $imageComparisonInfo = $this->imageComparisonInfoVector->get_1(0);
            $this->logUtil->putF_3($imageComparisonInfo->toString_0(), $this, $this->commonStrings->RUN);
            $latestBufferedImage = $imageComparisonInfo->getBufferedImages_0()->a[1];
            $this->imageComparisonInfoVector->remove_1($imageComparisonInfo);
            $this->index = ($this->index + 1);
            $this->logUtil->putF_3((\JR::s(\org\allbinary\string\CommonLabels::getInstance_0()->ELAPSED) . ($timeHelper->getElapsedTNT_0())), $this, $this->commonStrings->RUN);
            $this->setRunning_1(false);
            $this->logUtil->putF_3($this->commonStrings->END, $this, $this->commonStrings->RUN);
        } catch (\Throwable $jxN70163) {
            $jcN70163 = \JR::caught($jxN70163);
            if (($jcN70163 is \java\lang\Exception)) {
                $e = $jcN70163;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->RUN, $e);
            } else {
                throw $jxN70163;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageComparisonSearchWorker(): void {
    \org\allbinary\media\image\search\ImageComparisonSearchWorker::jclinit();
}

