// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class AdvancedRTSLayerFormFactory extends \org\allbinary\game\input\RTSLayerFormFactory {
    public dynamic $logUtil = null;
    public dynamic $scrollSelectionForm = null;
    public static bool $jci_AdvancedRTSLayerFormFactory = false;

    public static function jclinit(): void {
        if (self::$jci_AdvancedRTSLayerFormFactory) {
            return;
        }
        self::$jci_AdvancedRTSLayerFormFactory = true;
    }

    public function initFields_AdvancedRTSLayerFormFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AdvancedRTSLayerFormFactory_2(dynamic $label, dynamic $itemArrayFactoryInterface): this {
        $this->jinit_RTSLayerFormFactory_0();
        $this->initFields_AdvancedRTSLayerFormFactory();
        $scrollSelectionForm = \org\allbinary\graphics\form\ScrollSelectionForm::getNullScrollSelectionForm_0();
        try {
            $items = $itemArrayFactoryInterface->getItems_0();
            $scrollSelectionForm = \org\allbinary\game\layer\RTSScrollSelectionFormFactory::getInstance_2($label, $items);
        } catch (\Throwable $jxN80249) {
            $jcN80249 = \JR::caught($jxN80249);
            if (($jcN80249 is \java\lang\Exception)) {
                $e = $jcN80249;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->CONSTRUCTOR, $e);
            } else {
                throw $jxN80249;
            }
        }
        $this->scrollSelectionForm = $scrollSelectionForm;
        return $this;
    }
    public function getInstance_1(dynamic $rtsLayer): dynamic {
        return $this->scrollSelectionForm;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvancedRTSLayerFormFactory(): void {
    \org\allbinary\game\layer\AdvancedRTSLayerFormFactory::jclinit();
}

