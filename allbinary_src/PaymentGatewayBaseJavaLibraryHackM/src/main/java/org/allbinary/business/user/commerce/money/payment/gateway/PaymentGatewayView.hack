// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\gateway;

class PaymentGatewayView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $paymentGatewayInterface = null;
    public static bool $jci_PaymentGatewayView = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentGatewayView) {
            return;
        }
        self::$jci_PaymentGatewayView = true;
    }

    public function initFields_PaymentGatewayView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_PaymentGatewayView_1(dynamic $paymentGatewayInterface): this {
        $this->jinit_Object_0();
        $this->initFields_PaymentGatewayView();
        $this->paymentGatewayInterface = $paymentGatewayInterface;
        return $this;
    }
    public function getPaymentGatewayInterface_0(): dynamic {
        return $this->paymentGatewayInterface;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        return $hashMap;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, 'toXmlNode');
            }
            $hashMap = (new \org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayMapping())->jinit_PaymentGatewayMapping_1($this->paymentGatewayInterface)->toHashMap_0();
            $hashMap->putAll_1($this->toHashMap_0());
            $paymentGatewayNode = \org\allbinary\data\tree\dom\ModDomHelper::createNodeWithValueNodes_3($document, \JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$NAME), $hashMap);
            return $paymentGatewayNode;
        } catch (\Throwable $jxN70870) {
            $jcN70870 = \JR::caught($jxN70870);
            if (($jcN70870 is \java\lang\Exception)) {
                $e = $jcN70870;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->XSLLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toXmlNode', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70870;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentGatewayView(): void {
    \org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayView::jclinit();
}

