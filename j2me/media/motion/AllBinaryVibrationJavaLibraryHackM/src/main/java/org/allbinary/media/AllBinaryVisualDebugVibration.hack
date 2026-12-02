// Generated Code Do Not Modify
namespace org\allbinary\media;

class AllBinaryVisualDebugVibration extends \org\allbinary\media\AllBinaryVibrationME implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $displayInfoSingleton = null;
    public dynamic $timeDelayHelper = null;
    public dynamic $VIBRATING = null;
    public dynamic $myFontProcessor = null;
    public int $anchor = 0;
    public int $width = 0;
    public static bool $jci_AllBinaryVisualDebugVibration = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryVisualDebugVibration) {
            return;
        }
        self::$jci_AllBinaryVisualDebugVibration = true;
    }

    public function initFields_AllBinaryVisualDebugVibration(): this {
        $this->displayInfoSingleton = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->timeDelayHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(\java\lang\Integer::$MAX_VALUE);
        $this->VIBRATING = 'Vibrating';
        $this->myFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }

    public function jinit_AllBinaryVisualDebugVibration_0(): this {
        $this->jinit_AllBinaryVibrationME_0();
        $this->initFields_AllBinaryVisualDebugVibration();
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->width = $font->stringWidth_1($this->VIBRATING);
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function vibrate_3(int $duration, int $type, int $volume): void {
        $this->timeDelayHelper->delay = $duration;
    }
    public function paint_1(dynamic $graphics): void {
        if ($this->timeDelayHelper->isTimeTNT_0()) {
            $this->timeDelayHelper->delay = \java\lang\Integer::$MAX_VALUE;
            $this->myFontProcessor->process_1($graphics);
            $graphics->drawString_4($this->VIBRATING, \JR::i32($this->displayInfoSingleton->getLastHalfWidth_0() - (\JR::shr($this->width, 1))), 0, $this->anchor);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryVisualDebugVibration(): void {
    \org\allbinary\media\AllBinaryVisualDebugVibration::jclinit();
}

