// Generated Code Do Not Modify
namespace org\allbinary\game\part;

class CountedLayerInterfaceFactoryPart extends \java\lang\Object_ implements \org\allbinary\game\part\PartInterface, \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $updateMyFontProcessor = null;
    public dynamic $myFontProcessor = null;
    public dynamic $animationInterface = null;
    public int $total = 0;
    public dynamic $totalString = null;
    public int $xOffset = 0;
    public dynamic $countedPickedUpLayerInterfaceFactory = null;
    public dynamic $primitiveLongUtil = null;
    public static bool $jci_CountedLayerInterfaceFactoryPart = false;
    public static dynamic $NULL_COUNTED_LAYER_INTERFACE_FACTORY = null;

    public static function jclinit(): void {
        if (self::$jci_CountedLayerInterfaceFactoryPart) {
            return;
        }
        self::$jci_CountedLayerInterfaceFactoryPart = true;
        self::$NULL_COUNTED_LAYER_INTERFACE_FACTORY = (new \org\allbinary\game\part\CountedLayerInterfaceFactoryPart())->jinit_CountedLayerInterfaceFactoryPart_2(0, \org\allbinary\game\layer\pickup\CountedPickedUpLayerInterfaceFactory::$NULL_COUNTED_PICKUP_LAYER_FACTORY);
    }

    public function initFields_CountedLayerInterfaceFactoryPart(): this {
        $this->updateMyFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->myFontProcessor = $this->updateMyFontProcessor;
        $this->animationInterface = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
        $this->totalString = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_CHAR_ARRAY;
        $this->countedPickedUpLayerInterfaceFactory = \org\allbinary\game\layer\pickup\CountedPickedUpLayerInterfaceFactory::$NULL_COUNTED_PICKUP_LAYER_FACTORY;
        return $this;
    }
    public function jinit_CountedLayerInterfaceFactoryPart_2(int $total, dynamic $countedPickedUpLayerInterfaceFactory): this {
        $this->jinit_Object_0();
        $this->initFields_CountedLayerInterfaceFactoryPart();
        $this->primitiveLongUtil = \org\allbinary\logic\math\PrimitiveLongUtil::createPowerOfTen_1(1000);
        $this->init_2($total, $countedPickedUpLayerInterfaceFactory);
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->setXOffset_1(\JR::i32($font->charsWidth_3($this->totalString, 0, $this->primitiveLongUtil->getCurrentTotalDigits_0()) + (\JR::shr($font->getSize_0(), 1))));
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function init_2(int $total, dynamic $countedPickedUpLayerInterfaceFactory): void {
        $this->setCountedPickedUpLayerInterfaceFactory_1($countedPickedUpLayerInterfaceFactory);
        $this->total = $total;
    }
    public function getInstance_4(dynamic $hashtable, int $x, int $y, int $z): dynamic {
        if (($this->total > 0)) {
            $this->setTotal_1(\JR::i32($this->total - 1));
            return $this->getCountedPickedUpLayerInterfaceFactory_0()->getNextInstance_4($hashtable, $x, $y, $z);
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No more left. Could use a listener to automatically remove'));
        }
    }
    public function getTotal_0(): int {
        return $this->total;
    }
    public function setTotal_1(int $total): void {
        $this->total = $total;
        $this->totalString = $this->primitiveLongUtil->getCharArray_1($total);
        $this->myFontProcessor = $this->updateMyFontProcessor;
    }
    public function paint_1(dynamic $graphics): void {
        $this->myFontProcessor->process_1($graphics);
    }
    public function paintThreed_1(dynamic $graphics): void {
    }
    public function getAnimationInterface_0(): dynamic {
        return $this->animationInterface;
    }
    public function setAnimationInterface_1(dynamic $animationInterface): void {
        $this->animationInterface = $animationInterface;
    }
    public function getXOffset_0(): int {
        return $this->xOffset;
    }
    public function setXOffset_1(int $totalStringWidth): void {
        $this->xOffset = $totalStringWidth;
    }
    public function getTotalString_0(): dynamic {
        return $this->totalString;
    }
    public function getCountedPickedUpLayerInterfaceFactory_0(): dynamic {
        return $this->countedPickedUpLayerInterfaceFactory;
    }
    public function setCountedPickedUpLayerInterfaceFactory_1(dynamic $countedPickedUpLayerInterfaceFactory): void {
        $this->countedPickedUpLayerInterfaceFactory = $countedPickedUpLayerInterfaceFactory;
    }
}

<<__DynamicallyCallable>>
function jclinit_CountedLayerInterfaceFactoryPart(): void {
    \org\allbinary\game\part\CountedLayerInterfaceFactoryPart::jclinit();
}

