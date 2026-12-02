// Generated Code Do Not Modify
namespace org\allbinary\game\part;

class CountedLayersHudPaintable extends \java\lang\Object_ implements \org\allbinary\graphics\paint\PaintableInterface, \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $displayInfoSingleton = null;
    public dynamic $partInterfaceArray = null;
    public int $countedTotalStringColor = 0;
    public int $countedPartsBorder = 0;
    public int $startIndex = 0;
    public int $dropSize = 0;
    public dynamic $myFontProcessor = null;
    public int $height = 0;
    public static bool $jci_CountedLayersHudPaintable = false;
    public static int $XXStringWidth = 0;

    public static function jclinit(): void {
        if (self::$jci_CountedLayersHudPaintable) {
            return;
        }
        self::$jci_CountedLayersHudPaintable = true;
    }

    public function initFields_CountedLayersHudPaintable(): this {
        $this->displayInfoSingleton = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->myFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        return $this;
    }
    public function jinit_CountedLayersHudPaintable_5(dynamic $partInterfaceArray, int $dropSize, int $startIndex, int $countedTotalStringColor, int $countedPartsBorder): this {
        $this->jinit_Object_0();
        $this->initFields_CountedLayersHudPaintable();
        $this->partInterfaceArray = $partInterfaceArray;
        $this->startIndex = $startIndex;
        $this->countedTotalStringColor = $countedTotalStringColor;
        $this->countedPartsBorder = $countedPartsBorder;
        $this->dropSize = $dropSize;
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->height = $font->getHeight_0();
        if (($this->dropSize > $font->getHeight_0())) {
            $this->height = $this->dropSize;
        }
        if ((self::$XXStringWidth == 0)) {
            $XXString = 'XX';
            self::$XXStringWidth = $font->stringWidth_1($XXString);
        }
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function paint_1(dynamic $graphics): void {
        $this->myFontProcessor->process_1($graphics);
        $lastWidth = $this->displayInfoSingleton->getLastWidth_0();
        $widthEdge = \JR::i32($lastWidth - $this->dropSize);
        $size = \JR::alen($this->partInterfaceArray);
        $count = 0;
        $y = 0;
        $countedLayerInterfaceFactory = \JR::nul();
        $pickedUpLayerInterfaceFactoryInterface = \JR::nul();
        $layerInterface = \JR::nul();
        $charArray = \JR::nul();
        $index = $this->startIndex;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $countedLayerInterfaceFactory = $this->partInterfaceArray->a[$index];
            if (($countedLayerInterfaceFactory->getTotal_0() > 0)) {
                $pickedUpLayerInterfaceFactoryInterface = $countedLayerInterfaceFactory->getCountedPickedUpLayerInterfaceFactory_0();
                $layerInterface = $pickedUpLayerInterfaceFactoryInterface->getIconLayer_0();
                $y = \JR::i32(40 + (\JR::i32($count * $this->height)));
                $layerInterface->setPosition_3($widthEdge, $y, $layerInterface->getZP_0());
                $layerInterface->paint_1($graphics);
                $graphics->setColor_1($this->countedTotalStringColor);
                $countedLayerInterfaceFactory->paint_1($graphics);
                $charArray = $countedLayerInterfaceFactory->getTotalString_0();
                $graphics->drawChars_6($charArray, 0, \JR::alen($charArray), \JR::i32($widthEdge - $countedLayerInterfaceFactory->getXOffset_0()), $y, 0);
                $count = \JR::i32($count + 1);
            }
        }
        if (($count > 0)) {
            $graphics->setColor_1($this->countedPartsBorder);
            $graphics->drawRect_4(\JR::i32($lastWidth - (\JR::i32(self::$XXStringWidth + $this->dropSize))), 40, \JR::i32(self::$XXStringWidth + $this->dropSize), \JR::i32((\JR::i32($count * $this->height)) + 3));
        }
    }
    public function paintThreed_1(dynamic $graphics): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_CountedLayersHudPaintable(): void {
    \org\allbinary\game\part\CountedLayersHudPaintable::jclinit();
}

