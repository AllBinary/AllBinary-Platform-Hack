// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module;

class TestInputAutomationWorker extends \java\lang\Object_ {
    public dynamic $captureWorker = null;
    public dynamic $imageComparisonWorker = null;
    public dynamic $motionRectanglesWorker = null;
    public dynamic $changedPixelsImageComparisonResultsWorker = null;
    public dynamic $saveMotionRectanglesAsImagesWorker = null;
    public dynamic $moveMouseToFirstMotionRectanglesResultsWorker = null;
    public static bool $jci_TestInputAutomationWorker = false;

    public static function jclinit(): void {
        if (self::$jci_TestInputAutomationWorker) {
            return;
        }
        self::$jci_TestInputAutomationWorker = true;
    }

    public function initFields_TestInputAutomationWorker(): this {
        return $this;
    }
    public function jinit_TestInputAutomationWorker_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TestInputAutomationWorker();
        $this->captureWorker = (new \org\allbinary\input\media\image\capture\ScreenCaptureImagesWorker())->jinit_ScreenCaptureImagesWorker_0();
        $this->changedPixelsImageComparisonResultsWorker = (new \org\allbinary\media\image\comparison\SaveImageComparisonWorker())->jinit_SaveImageComparisonWorker_0();
        $this->saveMotionRectanglesAsImagesWorker = (new \org\allbinary\media\image\comparison\motion\SaveMotionRectanglesResultsWorker())->jinit_SaveMotionRectanglesResultsWorker_0();
        $this->moveMouseToFirstMotionRectanglesResultsWorker = (new \org\allbinary\media\image\comparison\motion\TestInputForMotionRectanglesResultsWorker())->jinit_TestInputForMotionRectanglesResultsWorker_0();
        $this->motionRectanglesWorker->addListenerInterface_1($this->saveMotionRectanglesAsImagesWorker);
        $this->motionRectanglesWorker->addListenerInterface_1($this->moveMouseToFirstMotionRectanglesResultsWorker);
        $this->imageComparisonWorker->addListenerInterface_1($this->changedPixelsImageComparisonResultsWorker);
        $this->imageComparisonWorker->addListenerInterface_1($this->motionRectanglesWorker);
        $this->captureWorker->addListenerInterface_1($this->imageComparisonWorker);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TestInputAutomationWorker(): void {
    \org\allbinary\input\automation\module\TestInputAutomationWorker::jclinit();
}

