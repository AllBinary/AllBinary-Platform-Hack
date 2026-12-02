// Generated Code Do Not Modify
namespace views\admin\payment\gateways;

class SelectExistingView extends \views\admin\payment\gateway\PaymentGatewayViewAbstract {
    public dynamic $logUtil = null;
    public static bool $jci_SelectExistingView = false;

    public static function jclinit(): void {
        if (self::$jci_SelectExistingView) {
            return;
        }
        self::$jci_SelectExistingView = true;
    }

    public function initFields_SelectExistingView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_SelectExistingView_1(dynamic $transformInfoInterface): this {
        $this->jinit_PaymentGatewayViewAbstract_1($transformInfoInterface);
        $this->initFields_SelectExistingView();
        return $this;
    }
    public function view_0(): dynamic {
        try {
            $paymentGatewayEntityInterface = \org\allbinary\data\tables\user\commerce\money\payment\gateway\PaymentGatewayEntityFactory::getInstance_0();
            $existingGateways = $paymentGatewayEntityInterface->findPaymentTypeVectorByStore_1($this->getPaymentGatewayPrimaryKey_0()->getStoreName_0());
            return (new \views\admin\payment\gateways\PaymentGatewaysView())->jinit_PaymentGatewaysView_2($this->getTransformInfoInterface_0(), $existingGateways)->view_0();
        } catch (\Throwable $jxN70986) {
            $jcN70986 = \JR::caught($jxN70986);
            if (($jcN70986 is \java\lang\Exception)) {
                $e = $jcN70986;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70986;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_SelectExistingView(): void {
    \views\admin\payment\gateways\SelectExistingView::jclinit();
}

