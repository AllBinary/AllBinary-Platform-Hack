// Generated Code Do Not Modify
namespace views\admin\payment\gateways;

class SelectNewView extends \views\admin\payment\gateway\PaymentGatewayViewAbstract {
    public dynamic $logUtil = null;
    public static bool $jci_SelectNewView = false;

    public static function jclinit(): void {
        if (self::$jci_SelectNewView) {
            return;
        }
        self::$jci_SelectNewView = true;
    }

    public function initFields_SelectNewView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_SelectNewView_1(dynamic $transformInfoInterface): this {
        $this->jinit_PaymentGatewayViewAbstract_1($transformInfoInterface);
        $this->initFields_SelectNewView();
        return $this;
    }
    public function view_0(): dynamic {
        try {
            $paymentGatewayEntityInterface = \org\allbinary\data\tables\user\commerce\money\payment\gateway\PaymentGatewayEntityFactory::getInstance_0();
            $existingGateways = $paymentGatewayEntityInterface->findPaymentTypeVectorByStore_1($this->getPaymentGatewayPrimaryKey_0()->getStoreName_0());
            $allGatewaysLessExisting = \org\allbinary\business\user\commerce\money\payment\types\BasicPaymentTypeUtil::getInstance_0()->difference_1($existingGateways);
            return (new \views\admin\payment\gateways\PaymentGatewaysView())->jinit_PaymentGatewaysView_2($this->getTransformInfoInterface_0(), $allGatewaysLessExisting)->view_0();
        } catch (\Throwable $jxN71186) {
            $jcN71186 = \JR::caught($jxN71186);
            if (($jcN71186 is \java\lang\Exception)) {
                $e = $jcN71186;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71186;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_SelectNewView(): void {
    \views\admin\payment\gateways\SelectNewView::jclinit();
}

