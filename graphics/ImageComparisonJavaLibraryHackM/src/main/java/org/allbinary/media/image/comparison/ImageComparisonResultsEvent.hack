// Generated Code Do Not Modify
namespace org\allbinary\media\image\comparison;

class ImageComparisonResultsEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $imageComparisonResult = null;
    public static bool $jci_ImageComparisonResultsEvent = false;

    public static function jclinit(): void {
        if (self::$jci_ImageComparisonResultsEvent) {
            return;
        }
        self::$jci_ImageComparisonResultsEvent = true;
    }

    public function initFields_ImageComparisonResultsEvent(): this {
        return $this;
    }
    public function jinit_ImageComparisonResultsEvent_2(dynamic $anyType, dynamic $imageComparisonInfo): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_ImageComparisonResultsEvent();
        $this->setImageComparisonResult_1($imageComparisonInfo);
        return $this;
    }
    public function getImageComparisonResult_0(): dynamic {
        return $this->imageComparisonResult;
    }
    public function setImageComparisonResult_1(dynamic $imageComparisonResult): void {
        $this->imageComparisonResult = $imageComparisonResult;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageComparisonResultsEvent(): void {
    \org\allbinary\media\image\comparison\ImageComparisonResultsEvent::jclinit();
}

