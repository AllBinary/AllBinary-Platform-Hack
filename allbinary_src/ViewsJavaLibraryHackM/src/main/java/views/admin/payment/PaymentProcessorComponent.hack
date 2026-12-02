// Generated Code Do Not Modify
namespace views\admin\payment;

class PaymentProcessorComponent extends \views\business\context\modules\storefront\HttpStoreComponentView {
    public dynamic $logUtil = null;
    public static bool $jci_PaymentProcessorComponent = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentProcessorComponent) {
            return;
        }
        self::$jci_PaymentProcessorComponent = true;
    }

    public function initFields_PaymentProcessorComponent(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PaymentProcessorComponent_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_PaymentProcessorComponent();
        return $this;
    }
    public function addDomNodeInterfaces_0(): void {
        $paymentProcessorInterface = \org\allbinary\business\user\commerce\money\payment\gateway\processor\PaymentProcessorInterfaceFactory::getInstance_0()->getInstance_1($this->getTransformInfoInterface_0());
        $paymentProcessorInterface->process_0();
        $httpTransformInfoInterface = $this->getTransformInfoInterface_0();
        $httpTransformInfoInterface->getWeblisketSession_0()->removeBasket_0();
        $this->addDomNodeInterface_1($paymentProcessorInterface);
    }
    public function view_0(): dynamic {
        try {
            $this->addDomNodeInterfaces_0();
            return parent::view_0();
        } catch (\Throwable $jxN69979) {
            $jcN69979 = \JR::caught($jxN69979);
            if (($jcN69979 is \java\lang\Exception)) {
                $e = $jcN69979;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN69979;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentProcessorComponent(): void {
    \views\admin\payment\PaymentProcessorComponent::jclinit();
}

