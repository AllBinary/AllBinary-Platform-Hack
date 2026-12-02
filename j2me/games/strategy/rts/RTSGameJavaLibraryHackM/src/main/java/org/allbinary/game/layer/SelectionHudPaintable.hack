// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class SelectionHudPaintable extends \org\allbinary\graphics\paint\InitUpdatePaintable implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public int $y = 0;
    public dynamic $primitiveLongUtil = null;
    public dynamic $updateMyFontProcessor = null;
    public dynamic $myFontProcessor = null;
    public int $x = 0;
    public int $textX = 0;
    public int $imageX = 0;
    public dynamic $basicColor = null;
    public int $color = 0;
    public int $width = 0;
    public int $height = 0;
    public dynamic $name = null;
    public dynamic $animationInterface = null;
    public int $backgroundColor = 0;
    public static bool $jci_SelectionHudPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_SelectionHudPaintable) {
            return;
        }
        self::$jci_SelectionHudPaintable = true;
    }

    public function initFields_SelectionHudPaintable(): this {
        $this->y = \JR::i32(\org\allbinary\input\motion\button\CommonButtons::getInstance_0()->STANDARD_BUTTON_SIZE + 17);
        $this->updateMyFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->myFontProcessor = $this->updateMyFontProcessor;
        $this->basicColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLACK;
        $this->name = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->animationInterface = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
        $this->backgroundColor = \JV::intValue_0(\org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->GREY);
        return $this;
    }
    public function jinit_SelectionHudPaintable_0(): this {
        $this->jinit_InitUpdatePaintable_0();
        $this->initFields_SelectionHudPaintable();
        $this->update_0();
        $this->primitiveLongUtil = \org\allbinary\logic\math\PrimitiveLongUtil::createPowerOfTen_1(10000);
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $commonButtons = \org\allbinary\input\motion\button\CommonButtons::getInstance_0();
        $font = $graphics->getFont_0();
        $this->setHeight_1(\JR::arith('PLUS', $commonButtons->STANDARD_BUTTON_SIZE, $font->getHeight_0()));
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function update_0(): void {
        $commonButtons = \org\allbinary\input\motion\button\CommonButtons::getInstance_0();
        $touchButtonLocationHelper = (new \org\allbinary\input\motion\button\TouchButtonLocationHelper())->jinit_TouchButtonLocationHelper_0();
        $displayInfoSingleton = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->x = \JR::i32($commonButtons->STANDARD_BUTTON_SIZE + $touchButtonLocationHelper->getColumnsRemainderHalf_0());
        $this->textX = \JR::i32($this->getX_0() + 4);
        $this->width = \JR::i32($displayInfoSingleton->getLastWidth_0() - \JR::i32($this->getX_0() * 2));
        $this->imageX = \JR::i32(\JR::i32($this->getWidth_0() + $touchButtonLocationHelper->getColumnsRemainderHalf_0()) - 10);
        $this->myFontProcessor = $this->updateMyFontProcessor;
    }
    public function updateSelectionInfo_0(): void {
    }
    public function updateInfo_0(): void {
    }
    public function getPrimitiveLongUtil_0(): dynamic {
        return $this->primitiveLongUtil;
    }
    public function setAnimationInterface_1(dynamic $animationInterface): void {
        $this->animationInterface = $animationInterface;
    }
    public function getAnimationInterface_0(): dynamic {
        return $this->animationInterface;
    }
    public function setName_1(dynamic $name): void {
        $this->name = $name;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $this->basicColor = $basicColor;
        $this->setColor_1($basicColor->intValue_0());
    }
    public function getBasicColorP_0(): dynamic {
        return $this->basicColor;
    }
    public function setColor_1(int $color): void {
        $this->color = $color;
    }
    public function getColor_0(): int {
        return $this->color;
    }
    public function getWidth_0(): int {
        return $this->width;
    }
    public function setHeight_1(int $height): void {
        $this->height = $height;
    }
    public function getHeight_0(): int {
        return $this->height;
    }
    public function getX_0(): int {
        return $this->x;
    }
    public function paint_1(dynamic $graphics): void {
        $this->myFontProcessor->process_1($graphics);
        $graphics->setColor_1($this->backgroundColor);
        $graphics->drawRect_4($this->getX_0(), $this->y, $this->getWidth_0(), $this->getHeight_0());
        $graphics->setColor_1($this->getColor_0());
        $graphics->drawString_4($this->getName_0(), $this->textX, $this->y, 0);
    }
}

<<__DynamicallyCallable>>
function jclinit_SelectionHudPaintable(): void {
    \org\allbinary\game\layer\SelectionHudPaintable::jclinit();
}

