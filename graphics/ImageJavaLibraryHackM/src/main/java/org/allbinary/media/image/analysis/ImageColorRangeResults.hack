// Generated Code Do Not Modify
namespace org\allbinary\media\image\analysis;

class ImageColorRangeResults extends \java\lang\Object_ {
    public dynamic $colorRangeInterface = null;
    public int $matchingPixelsChecked = 0;
    public int $totalPixelsChecked = 0;
    public static bool $jci_ImageColorRangeResults = false;

    public static function jclinit(): void {
        if (self::$jci_ImageColorRangeResults) {
            return;
        }
        self::$jci_ImageColorRangeResults = true;
    }

    public function initFields_ImageColorRangeResults(): this {
        return $this;
    }
    public function jinit_ImageColorRangeResults_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageColorRangeResults();
        $this->setColorRangeInterface_1((new \org\allbinary\media\image\analysis\ColorRange())->jinit_ColorRange_0());
        return $this;
    }
    public function getColorRangeInterface_0(): dynamic {
        return $this->colorRangeInterface;
    }
    public function setColorRangeInterface_1(dynamic $colorRangeInterface): void {
        $this->colorRangeInterface = $colorRangeInterface;
    }
    public function getMatchingPixelsChecked_0(): int {
        return $this->matchingPixelsChecked;
    }
    public function setMatchingPixelsChecked_1(int $matchingPixelsChecked): void {
        $this->matchingPixelsChecked = $matchingPixelsChecked;
    }
    public function addMatchingPixelsChecked_0(): void {
        $this->matchingPixelsChecked = ($this->matchingPixelsChecked + 1);
    }
    public function getTotalPixelsChecked_0(): int {
        return $this->totalPixelsChecked;
    }
    public function addTotalPixelsChecked_0(): void {
        $this->totalPixelsChecked = ($this->totalPixelsChecked + 1);
    }
    public function setTotalPixelsChecked_1(int $totalPixelsChecked): void {
        $this->totalPixelsChecked = $totalPixelsChecked;
    }
    public function getPercent_0(): num {
        return (\JR::f32(\JR::ddiv(\JR::f32($this->getMatchingPixelsChecked_0()), \JR::f32($this->getTotalPixelsChecked_0()))));
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageColorRangeResults(): void {
    \org\allbinary\media\image\analysis\ImageColorRangeResults::jclinit();
}

