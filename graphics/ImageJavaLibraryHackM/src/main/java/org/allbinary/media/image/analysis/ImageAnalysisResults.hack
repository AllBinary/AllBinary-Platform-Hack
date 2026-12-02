// Generated Code Do Not Modify
namespace org\allbinary\media\image\analysis;

class ImageAnalysisResults extends \java\lang\Object_ {
    public dynamic $imageColorRangeResults = null;
    public dynamic $imageColorResults = null;
    public num $averageAmbientLevel = 0.0;
    public static bool $jci_ImageAnalysisResults = false;

    public static function jclinit(): void {
        if (self::$jci_ImageAnalysisResults) {
            return;
        }
        self::$jci_ImageAnalysisResults = true;
    }

    public function initFields_ImageAnalysisResults(): this {
        return $this;
    }
    public function jinit_ImageAnalysisResults_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageAnalysisResults();
        $this->imageColorRangeResults = (new \org\allbinary\media\image\analysis\ImageColorRangeResults())->jinit_ImageColorRangeResults_0();
        $this->imageColorResults = (new \org\allbinary\media\image\analysis\ImageColorResults())->jinit_ImageColorResults_0();
        return $this;
    }
    public function getImageColorRangeResults_0(): dynamic {
        return $this->imageColorRangeResults;
    }
    public function setImageColorRangeResults_1(dynamic $imageColorRangeResults): void {
        $this->imageColorRangeResults = $imageColorRangeResults;
    }
    public function getAverageAmbientLevel_0(): num {
        return $this->averageAmbientLevel;
    }
    public function setAverageAmbientLevel_1(num $averageAmbientLevel): void {
        $this->averageAmbientLevel = $averageAmbientLevel;
    }
    public function getImageColorResults_0(): dynamic {
        return $this->imageColorResults;
    }
    public function setImageColorResults_1(dynamic $imageColorResults): void {
        $this->imageColorResults = $imageColorResults;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageAnalysisResults(): void {
    \org\allbinary\media\image\analysis\ImageAnalysisResults::jclinit();
}

