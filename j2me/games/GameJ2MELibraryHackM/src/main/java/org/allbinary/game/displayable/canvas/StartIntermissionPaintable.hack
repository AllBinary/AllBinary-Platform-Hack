// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class StartIntermissionPaintable extends \org\allbinary\graphics\paint\InitUpdatePaintable implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $fontDebugFactory = null;
    public dynamic $basicSetColorUtil = null;
    public dynamic $gameCanvas = null;
    public dynamic $stringArray = null;
    public int $fontSize = 0;
    public dynamic $font = null;
    public dynamic $lastWidth = null;
    public dynamic $updateMyFontProcessor = null;
    public dynamic $myFontProcessor = null;
    public dynamic $basicColor = null;
    public int $color = 0;
    public dynamic $lineYOffsetArray = null;
    public bool $hasChanged = false;
    public int $anchor = 0;
    public int $fontHeightP = 0;
    public dynamic $BEGIN_LEVEL = null;
    public dynamic $EMPTY_STRING = null;
    public static bool $jci_StartIntermissionPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_StartIntermissionPaintable) {
            return;
        }
        self::$jci_StartIntermissionPaintable = true;
    }

    public function initFields_StartIntermissionPaintable(): this {
        $this->fontDebugFactory = \org\allbinary\graphics\font\FontDebugFactory::getInstance_0();
        $this->basicSetColorUtil = \org\allbinary\graphics\color\BasicColorSetUtil::getInstance_0();
        $this->updateMyFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->myFontProcessor = $this->updateMyFontProcessor;
        $this->basicColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLACK;
        $this->lineYOffsetArray = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY;
        $this->hasChanged = true;
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        $this->BEGIN_LEVEL = 'Begin Level ';
        $this->EMPTY_STRING = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        return $this;
    }
    public function jinit_StartIntermissionPaintable_4(dynamic $gameCanvas, dynamic $stringArray, dynamic $basicColor, dynamic $font): this {
        $this->jinit_InitUpdatePaintable_0();
        $this->initFields_StartIntermissionPaintable();
        $this->gameCanvas = $gameCanvas;
        $this->stringArray = $stringArray;
        $this->lastWidth = \JR::newArray(\JR::alen($this->stringArray), 0);
        $this->setBasicColorP_1($basicColor);
        $this->color = $basicColor->intValue_0();
        $this->fontSize = $font->getSize_0();
        $this->font = $font;
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->fontHeightP = $font->getHeight_0();
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function paint_1(dynamic $graphics): void {
        $this->myFontProcessor->process_1($graphics);
        $existingFont = $graphics->getFont_0();
        $this->fontDebugFactory->setFont_2($this->font, $graphics);
        $displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->basicColor, $this->color);
        $beginWidth = 0;
        $index = \JR::i32(\JR::alen($this->lineYOffsetArray) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            if ($this->hasChanged) {
                $this->lastWidth->a[$index] = (\JR::shr($graphics->getFont_0()->stringWidth_1($this->stringArray->a[$index]), 1));
            }
            $beginWidth = $this->lastWidth->a[$index];
            $graphics->drawString_4($this->stringArray->a[$index], \JR::i32($displayInfo->getLastHalfWidth_0() - $beginWidth), \JR::i32($displayInfo->getLastHalfHeight_0() - $this->lineYOffsetArray->a[$index]), $this->anchor);
        }
        $this->hasChanged = false;
        $this->fontDebugFactory->setFont_2($existingFont, $graphics);
    }
    public function update_0(): void {
        $level = $this->gameCanvas->getLayerManager_0()->getGameInfo_0()->getCurrentLevel_0();
        $this->stringArray->a[0] = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->BEGIN_LEVEL)->appendint_1($level)->toString_0();
        $index = \JR::i32(\JR::alen($this->stringArray) - 1);
        for (; ($index >= 1); $index = \JR::i32($index - 1)) {
            $this->stringArray->a[$index] = $this->EMPTY_STRING;
        }
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $this->basicColor = $basicColor;
    }
    public function getBasicColorP_0(): dynamic {
        return $this->basicColor;
    }
}

<<__DynamicallyCallable>>
function jclinit_StartIntermissionPaintable(): void {
    \org\allbinary\game\displayable\canvas\StartIntermissionPaintable::jclinit();
}

