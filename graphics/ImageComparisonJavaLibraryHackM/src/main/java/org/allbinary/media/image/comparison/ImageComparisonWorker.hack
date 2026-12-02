// Generated Code Do Not Modify
namespace org\allbinary\media\image\comparison;

class ImageComparisonWorker extends \org\allbinary\logic\util\event\handler\BasicEventHandler implements \org\allbinary\input\media\image\capture\CapturedImageWorkerResultsListener {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $bufferedImageVector = null;
    public dynamic $imageComparatorConstraintsInterface = null;
    public dynamic $imageComparator = null;
    public bool $running = false;
    public int $index2 = 0;
    public static bool $jci_ImageComparisonWorker = false;

    public static function jclinit(): void {
        if (self::$jci_ImageComparisonWorker) {
            return;
        }
        self::$jci_ImageComparisonWorker = true;
    }

    public function initFields_ImageComparisonWorker(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->bufferedImageVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_ImageComparisonWorker_1(dynamic $imageComparatorConstraintsInterface): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_ImageComparisonWorker();
        $this->imageComparatorConstraintsInterface = $imageComparatorConstraintsInterface;
        $this->imageComparator = (new \org\allbinary\media\image\comparison\ImageComparator())->jinit_ImageComparator_1($imageComparatorConstraintsInterface);
        return $this;
    }
    public function isRunning_0(): bool {
        return $this->running;
    }
    public function setRunning_1(bool $running): void {
        $this->running = $running;
    }
    public function onCaptureEvent_1(dynamic $capturedImageWorkerResultsEvent): void {
        $this->bufferedImageVector->add_1($capturedImageWorkerResultsEvent);
        if (($this->bufferedImageVector->size_0() > 1)) {
            $this->run_0();
        }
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
            if ($this->imageComparatorConstraintsInterface->isFrameAllowed_1($this->index2)) {
                $capturedImageWorkerResultsEvent = \JR::newArray(2, null);
                $capturedImageWorkerResultsEvent->a[0] = $this->bufferedImageVector->get_1(0);
                $capturedImageWorkerResultsEvent->a[1] = $this->bufferedImageVector->get_1(1);
                if (($this->imageComparatorConstraintsInterface->isImageValid_1($capturedImageWorkerResultsEvent->a[0]->getBufferedImage_0()) && $this->imageComparatorConstraintsInterface->isImageValid_1($capturedImageWorkerResultsEvent->a[1]->getBufferedImage_0()))) {
                    $imageComparisonResult = $this->imageComparator->compare_5($capturedImageWorkerResultsEvent->a[0]->getBufferedImage_0(), $capturedImageWorkerResultsEvent->a[1]->getBufferedImage_0(), $capturedImageWorkerResultsEvent->a[0]->getFrame_0(), $capturedImageWorkerResultsEvent->a[1]->getFrame_0(), 0);
                    $frame = $capturedImageWorkerResultsEvent->a[1]->getFrame_0();
                    $imageComparisonResultFrameCacheable = (new \org\allbinary\media\image\comparison\ImageComparisonResultFrameCacheable())->jinit_ImageComparisonResultFrameCacheable_2($imageComparisonResult, $frame);
                    \org\allbinary\media\image\comparison\ImageComparisonResultCacheSingleton::getInstance_0()->add_1($imageComparisonResultFrameCacheable);
                    $this->fireEvent_1((new \org\allbinary\media\image\comparison\ImageComparisonResultsEvent())->jinit_ImageComparisonResultsEvent_2($this, $imageComparisonResult));
                    $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Image Comparison Result: ')->append_1($imageComparisonResult->toString_0())->append_1(' for frame: ')->appendlong_1($frame)->toString_0(), $this, $this->commonStrings->RUN);
                } else {
                    $this->logUtil->putF_3('An Image Was Not Valid: Image Worker Event Processing terminated', $this, $this->commonStrings->RUN);
                }
            }
            $this->bufferedImageVector->remove_1(0);
            $this->index2 = \JR::i32($this->index2 + 1);
            $message = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Frame: ')->appendint_1($this->index2)->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->ELAPSED)->appendlong_1($timeHelper->getElapsedTNT_0())->toString_0();
            $this->logUtil->putF_3($message, $this, $this->commonStrings->RUN);
            $this->setRunning_1(false);
            $this->logUtil->putF_3($this->commonStrings->END, $this, $this->commonStrings->RUN);
        } catch (\Throwable $jxN70507) {
            $jcN70507 = \JR::caught($jxN70507);
            if (($jcN70507 is \java\lang\Exception)) {
                $e = $jcN70507;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->RUN, $e);
            } else {
                throw $jxN70507;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageComparisonWorker(): void {
    \org\allbinary\media\image\comparison\ImageComparisonWorker::jclinit();
}

