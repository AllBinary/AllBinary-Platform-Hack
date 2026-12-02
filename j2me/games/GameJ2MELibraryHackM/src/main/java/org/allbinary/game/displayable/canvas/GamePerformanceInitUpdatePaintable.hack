// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class GamePerformanceInitUpdatePaintable extends \org\allbinary\graphics\paint\InitUpdatePaintable implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public int $halfHeight = 0;
    public dynamic $yArray = null;
    public dynamic $myFontProcessor = null;
    public dynamic $baseRefreshHelperCharArray = null;
    public int $defaultStringWidth = 0;
    public int $RED = 0;
    public static bool $jci_GamePerformanceInitUpdatePaintable = false;

    public static function jclinit(): void {
        if (self::$jci_GamePerformanceInitUpdatePaintable) {
            return;
        }
        self::$jci_GamePerformanceInitUpdatePaintable = true;
    }

    public function initFields_GamePerformanceInitUpdatePaintable(): this {
        $this->halfHeight = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0()->getLastHalfHeight_0();
        $this->yArray = \JR::arr(vec[\JR::i32($this->halfHeight + 30), \JR::i32($this->halfHeight + 30), \JR::i32(\JR::i32($this->halfHeight + 30) + 15), \JR::i32(\JR::i32($this->halfHeight + 30) + 15), \JR::i32(\JR::i32($this->halfHeight + 30) + 30), \JR::i32(\JR::i32($this->halfHeight + 30) + 30), \JR::i32(\JR::i32($this->halfHeight + 30) + 45), \JR::i32(\JR::i32($this->halfHeight + 30) + 45)]);
        $this->myFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->baseRefreshHelperCharArray = \JR::newArray2(0, 0, 0);
        $this->RED = \JV::intValue_0(\org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->RED);
        return $this;
    }

    public function jinit_GamePerformanceInitUpdatePaintable_0(): this {
        $this->jinit_InitUpdatePaintable_0();
        $this->initFields_GamePerformanceInitUpdatePaintable();
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->defaultStringWidth = \org\allbinary\graphics\font\MyFontProcessor::defaultStringWidth_2($font, 2);
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function init_0(): void {
    }
    public function update_0(): void {
        $this->baseRefreshHelperCharArray = \org\allbinary\canvas\GameStatisticsFactory::getInstance_0()->to2DCharArray_0();
    }
    public function paint_1(dynamic $graphics): void {
        $this->myFontProcessor->process_1($graphics);
        $graphics->setColor_1($this->RED);
        $charArray = \JR::nul();
        $charArray2 = \JR::nul();
        $size2 = 0;
        $size3 = 0;
        $size = \JR::i32(\JR::alen($this->baseRefreshHelperCharArray) - 2);
        $index = $size;
        for (; ($index >= 0); $index = \JR::i32($index - 2)) {
            $charArray = $this->baseRefreshHelperCharArray->a[$index];
            $charArray2 = $this->baseRefreshHelperCharArray->a[\JR::i32($index + 1)];
            $size2 = \JR::alen($charArray);
            $size3 = \JR::alen($charArray2);
            $graphics->drawChars_6($charArray, 0, $size2, 0, $this->yArray->a[$index], 0);
            $graphics->drawChars_6($charArray2, 0, $size3, \JR::i32($size2 * $this->defaultStringWidth), $this->yArray->a[\JR::i32($index + 1)], 0);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GamePerformanceInitUpdatePaintable(): void {
    \org\allbinary\game\displayable\canvas\GamePerformanceInitUpdatePaintable::jclinit();
}

