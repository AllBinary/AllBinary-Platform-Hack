// Generated Code Do Not Modify
namespace views\admin\payment\gateway;

class PaymentGatewayComponent extends \views\business\context\modules\storefront\HttpStoreComponentView {
    public dynamic $logUtil = null;
    public dynamic $paymentGatewayInterface = null;
    public static bool $jci_PaymentGatewayComponent = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentGatewayComponent) {
            return;
        }
        self::$jci_PaymentGatewayComponent = true;
    }

    public function initFields_PaymentGatewayComponent(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PaymentGatewayComponent_2(dynamic $transformInfoInterface, dynamic $paymentGatewayInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_PaymentGatewayComponent();
        $this->paymentGatewayInterface = $paymentGatewayInterface;
        return $this;
    }
    public function addDomNodeInterfaces_0(): void {
        $paymentType = \org\allbinary\business\user\commerce\money\payment\types\BasicPaymentTypeUtil::getInstance_0()->get_1($this->paymentGatewayInterface->getName_0());
        $paymentGatewayDomNodeFactoryInterface = $paymentType->getPaymentGatewayDomNodeFactoryInterface_0();
        $domNodeInterface = $paymentGatewayDomNodeFactoryInterface->getInstance_1($this->paymentGatewayInterface);
        $this->addDomNodeInterface_1($domNodeInterface);
    }
    public function view_0(): dynamic {
        try {
            $this->addDomNodeInterfaces_0();
            return parent::view_0();
        } catch (\Throwable $jxN70678) {
            $jcN70678 = \JR::caught($jxN70678);
            if (($jcN70678 is \java\lang\Exception)) {
                $e = $jcN70678;
            $error = 'Failed to view payment gateway';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            return $error;
            } else {
                throw $jxN70678;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentGatewayComponent(): void {
    \views\admin\payment\gateway\PaymentGatewayComponent::jclinit();
}

