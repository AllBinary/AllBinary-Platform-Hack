// Generated Code Do Not Modify
namespace org\allbinary\media\image\comparison\motion;

class MotionRectanglesWorker extends \org\allbinary\logic\util\event\handler\BasicEventHandler implements \org\allbinary\media\image\comparison\ImageComparisonResultsListener {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $imageComparisonInfoVector = null;
    public dynamic $motionRectangleConstraintsInterface = null;
    public int $index = 0;
    public bool $running = false;
    public static bool $jci_MotionRectanglesWorker = false;

    public static function jclinit(): void {
        if (self::$jci_MotionRectanglesWorker) {
            return;
        }
        self::$jci_MotionRectanglesWorker = true;
    }

    public function initFields_MotionRectanglesWorker(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->imageComparisonInfoVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_MotionRectanglesWorker_1(dynamic $motionRectangleConstraintsInterface): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_MotionRectanglesWorker();
        $this->motionRectangleConstraintsInterface = $motionRectangleConstraintsInterface;
        return $this;
    }
    public function onImageComparisonResultsEvent_1(dynamic $imageComparisonResultsEvent): void {
        $this->imageComparisonInfoVector->add_1($imageComparisonResultsEvent);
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
            $imageComparisonResultsEvent = $this->imageComparisonInfoVector->get_1(0);
            $imageComparisonInfo = $imageComparisonResultsEvent->getImageComparisonResult_0();
            $this->logUtil->putF_3($imageComparisonInfo->toString_0(), $this, $this->commonStrings->RUN);
            $allMotionRectangles = (new \org\allbinary\media\image\comparison\motion\AllMotionRectangles())->jinit_AllMotionRectangles_1($imageComparisonInfo);
            \org\allbinary\media\image\comparison\motion\AllMotionRectanglesResultsCacheSingleton::getInstance_0()->add_1((new \org\allbinary\media\image\comparison\motion\MotionRectanglesResultsFrameCacheable())->jinit_MotionRectanglesResultsFrameCacheable_2($allMotionRectangles, $imageComparisonInfo->getFrameTwo_0()));
            $consolidatedMotionRectangles = (new \org\allbinary\media\image\comparison\motion\ConsolidateMotionRectangles())->jinit_ConsolidateMotionRectangles_1($allMotionRectangles);
            \org\allbinary\media\image\comparison\motion\ConsolidatedMotionRectanglesResultsCacheSingleton::getInstance_0()->add_1((new \org\allbinary\media\image\comparison\motion\MotionRectanglesResultsFrameCacheable())->jinit_MotionRectanglesResultsFrameCacheable_2($consolidatedMotionRectangles, $imageComparisonInfo->getFrameTwo_0()));
            $constrainedMotionRectangles = (new \org\allbinary\media\image\comparison\motion\ConstrainedMotionRectangles())->jinit_ConstrainedMotionRectangles_2($this->motionRectangleConstraintsInterface, $consolidatedMotionRectangles);
            $constrainedMotionRectangles->applyMotionRectangleConstraints_1($consolidatedMotionRectangles);
            \org\allbinary\media\image\comparison\motion\ConstrainedMotionRectanglesResultsCacheSingleton::getInstance_0()->add_1((new \org\allbinary\media\image\comparison\motion\MotionRectanglesResultsFrameCacheable())->jinit_MotionRectanglesResultsFrameCacheable_2($constrainedMotionRectangles, $imageComparisonInfo->getFrameTwo_0()));
            $this->fireEvent_1((new \org\allbinary\media\image\comparison\motion\MotionRectanglesResultsEvent())->jinit_MotionRectanglesResultsEvent_3($this, $imageComparisonInfo->getFrameTwo_0(), $constrainedMotionRectangles));
            $this->imageComparisonInfoVector->remove_1($imageComparisonResultsEvent);
            $this->index = ($this->index + 1);
            $this->logUtil->putF_3((\JR::s(\org\allbinary\string\CommonLabels::getInstance_0()->ELAPSED) . ($timeHelper->getElapsedTNT_0())), $this, $this->commonStrings->RUN);
            $this->setRunning_1(false);
            $this->logUtil->putF_3($this->commonStrings->END, $this, $this->commonStrings->RUN);
        } catch (\Throwable $jxN70578) {
            $jcN70578 = \JR::caught($jxN70578);
            if (($jcN70578 is \java\lang\Exception)) {
                $e = $jcN70578;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->RUN, $e);
            } else {
                throw $jxN70578;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionRectanglesWorker(): void {
    \org\allbinary\media\image\comparison\motion\MotionRectanglesWorker::jclinit();
}

