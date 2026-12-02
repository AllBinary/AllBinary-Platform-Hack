// Generated Code Do Not Modify
namespace org\allbinary\game\layer\item;

class RTSLayerCostAnimation extends \org\allbinary\animation\Animation implements \org\allbinary\game\rts\technology\event\TechEventListenerInterface, \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $logUtil = null;
    public dynamic $primitiveLongUtil = null;
    public dynamic $DOLLAR = null;
    public dynamic $image = null;
    public dynamic $layerInterfaceFactoryInterface = null;
    public dynamic $myFontProcessor = null;
    public dynamic $costString = null;
    public int $len = 0;
    public int $adjustedCostX = 0;
    public int $fontHeight = 0;
    public static bool $jci_RTSLayerCostAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_RTSLayerCostAnimation) {
            return;
        }
        self::$jci_RTSLayerCostAnimation = true;
    }

    public function initFields_RTSLayerCostAnimation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->primitiveLongUtil = \org\allbinary\logic\math\PrimitiveLongUtil::createPowerOfTen_1(10000);
        $this->DOLLAR = '$';
        $this->myFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->costString = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_CHAR_ARRAY;
        $this->fontHeight = 0;
        return $this;
    }
    public function jinit_RTSLayerCostAnimation_2(dynamic $image, dynamic $layerInterfaceFactoryInterface): this {
        $this->jinit_Animation_0();
        $this->initFields_RTSLayerCostAnimation();
        $this->image = $image;
        $this->layerInterfaceFactoryInterface = $layerInterfaceFactoryInterface;
        $this->update_0();
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->fontHeight = $font->getHeight_0();
        $this->adjustedCostX = $font->stringWidth_1($this->DOLLAR);
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function onEvent_1(dynamic $event): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onTechEvent_1(dynamic $event): void {
        try {
            $this->update_0();
        } catch (\Throwable $jxN75021) {
            $jcN75021 = \JR::caught($jxN75021);
            if (($jcN75021 is \java\lang\Exception)) {
                $e = $jcN75021;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'onTechEvent', $e);
            } else {
                throw $jxN75021;
            }
        }
    }
    public function update_0(): void {
        $this->len = 0;
        $this->costString = $this->primitiveLongUtil->getCharArray_1($this->layerInterfaceFactoryInterface->getCost_0());
        $this->len = $this->primitiveLongUtil->getCurrentTotalDigits_0();
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->myFontProcessor->process_1($graphics);
        parent::paintXY_3($graphics, $x, $y);
        $adjustedCostY = \JR::i32($this->image->getHeight_0() - $this->fontHeight);
        $xa = \JR::i32($x + 2);
        $graphics->drawString_4($this->DOLLAR, $xa, \JR::i32($y + $adjustedCostY), 0);
        $graphics->drawChars_6($this->costString, 0, $this->len, \JR::i32($x + $this->adjustedCostX), \JR::i32($y + $adjustedCostY), 0);
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSLayerCostAnimation(): void {
    \org\allbinary\game\layer\item\RTSLayerCostAnimation::jclinit();
}

