// Generated Code Do Not Modify
namespace org\allbinary\input\media\image\capture;

class ScreenCaptureImagesWorker extends \org\allbinary\logic\util\event\handler\BasicEventHandler implements \org\allbinary\input\media\image\capture\CaptureWorkerInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public bool $running = false;
    public dynamic $screenScavangerRobot = null;
    public static bool $jci_ScreenCaptureImagesWorker = false;
    public static int $index = 0;

    public static function jclinit(): void {
        if (self::$jci_ScreenCaptureImagesWorker) {
            return;
        }
        self::$jci_ScreenCaptureImagesWorker = true;
    }

    public function initFields_ScreenCaptureImagesWorker(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_ScreenCaptureImagesWorker_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_ScreenCaptureImagesWorker();
        $this->screenScavangerRobot = (new \org\allbinary\input\media\image\capture\ScreenScavangerRobot())->jinit_ScreenScavangerRobot_0();
        self::$index = \org\allbinary\input\media\image\capture\ProcessingFrameIndexFactory::next_0();
        return $this;
    }
    public function isRunning_0(): bool {
        return $this->running;
    }
    public function setRunning_1(bool $running): void {
        $this->running = $running;
    }
    public function setThread_1(dynamic $thread): void {
    }
    public function run_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->RUN);
            $this->setRunning_1(true);
            $timeHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(1000);
            while ($this->isRunning_0()) {
                $timeHelper->setStartTimeTNT_0();
                $bufferedImage = $this->screenScavangerRobot->getScreenAsBufferedImages_0()->a[0];
                $frame = \JR::box('Long', self::$index);
                self::$index = (self::$index + 1);
                \org\allbinary\input\media\image\capture\CapturedBufferedImagesCacheSingleton::getInstance_0()->add_1((new \org\allbinary\media\image\cache\BufferedImageFrameCacheable())->jinit_BufferedImageFrameCacheable_2($bufferedImage, $frame));
                $capturedImageEvent = (new \org\allbinary\input\media\image\capture\CapturedImageWorkerResultsEvent())->jinit_CapturedImageWorkerResultsEvent_3($this, $frame, $bufferedImage);
                $this->fireEvent_1($capturedImageEvent);
                $this->logUtil->putF_3((\JR::s(\org\allbinary\string\CommonLabels::getInstance_0()->ELAPSED) . ($timeHelper->getElapsedTNT_0())), $this, $this->commonStrings->RUN);
                $this->setRunning_1(false);
            }
            $this->logUtil->putF_3($this->commonStrings->END, $this, $this->commonStrings->RUN);
        } catch (\Throwable $jxN70438) {
            $jcN70438 = \JR::caught($jxN70438);
            if (($jcN70438 is \java\lang\Exception)) {
                $e = $jcN70438;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->RUN, $e);
            } else {
                throw $jxN70438;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ScreenCaptureImagesWorker(): void {
    \org\allbinary\input\media\image\capture\ScreenCaptureImagesWorker::jclinit();
}

