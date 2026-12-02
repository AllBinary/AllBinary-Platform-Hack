// Generated Code Do Not Modify
namespace org\allbinary\media\image\search;

class ImageComparisonSearchResultsEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $imageComparisonSearch = null;
    public static bool $jci_ImageComparisonSearchResultsEvent = false;

    public static function jclinit(): void {
        if (self::$jci_ImageComparisonSearchResultsEvent) {
            return;
        }
        self::$jci_ImageComparisonSearchResultsEvent = true;
    }

    public function initFields_ImageComparisonSearchResultsEvent(): this {
        return $this;
    }
    public function jinit_ImageComparisonSearchResultsEvent_2(dynamic $anyType, dynamic $imageComparisonSearch): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_ImageComparisonSearchResultsEvent();
        $this->setImageComparisonSearch_1($imageComparisonSearch);
        return $this;
    }
    public function getImageComparisonSearch_0(): dynamic {
        return $this->imageComparisonSearch;
    }
    public function setImageComparisonSearch_1(dynamic $imageComparisonSearch): void {
        $this->imageComparisonSearch = $imageComparisonSearch;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageComparisonSearchResultsEvent(): void {
    \org\allbinary\media\image\search\ImageComparisonSearchResultsEvent::jclinit();
}

