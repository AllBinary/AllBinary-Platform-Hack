// Generated Code Do Not Modify
namespace org\allbinary\input\media\image\capture;

class CapturedImageWorkerResultsEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $frame = null;
    public dynamic $bufferedImage = null;
    public static bool $jci_CapturedImageWorkerResultsEvent = false;

    public static function jclinit(): void {
        if (self::$jci_CapturedImageWorkerResultsEvent) {
            return;
        }
        self::$jci_CapturedImageWorkerResultsEvent = true;
    }

    public function initFields_CapturedImageWorkerResultsEvent(): this {
        return $this;
    }
    public function jinit_CapturedImageWorkerResultsEvent_3(dynamic $anyType, dynamic $frame, dynamic $bufferedImage): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_CapturedImageWorkerResultsEvent();
        $this->frame = $frame;
        $this->setBufferedImage_1($bufferedImage);
        return $this;
    }
    public function getBufferedImage_0(): dynamic {
        return $this->bufferedImage;
    }
    public function setBufferedImage_1(dynamic $bufferedImage): void {
        $this->bufferedImage = $bufferedImage;
    }
    public function getFrame_0(): dynamic {
        return $this->frame;
    }
}

<<__DynamicallyCallable>>
function jclinit_CapturedImageWorkerResultsEvent(): void {
    \org\allbinary\input\media\image\capture\CapturedImageWorkerResultsEvent::jclinit();
}

