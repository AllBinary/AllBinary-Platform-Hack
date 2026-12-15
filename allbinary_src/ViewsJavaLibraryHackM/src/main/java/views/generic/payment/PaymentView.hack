// Generated Code Do Not Modify
namespace views\generic\payment;

class PaymentView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public static bool $jci_PaymentView = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentView) {
            return;
        }
        self::$jci_PaymentView = true;
    }

    public function initFields_PaymentView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PaymentView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_PaymentView();
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            $paymentNode = $document->createElement_1(\org\allbinary\business\user\commerce\money\payment\PaymentData::$PAYMENT);
            $document->appendChild_1($paymentNode);
            $paymentVector = \org\allbinary\data\tables\user\commerce\money\payment\PaymentEntityFactory::getInstance_0()->getPaymentEntityInstance_0()->get_1($this->getWeblisketSession_0()->getUserName_0());
            $size = $paymentVector->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $payment = $paymentVector->get_1($index);
                $paymentNode->appendChild_1($payment->toXmlNode_1($document));
            }
            return $paymentNode;
        } catch (\Throwable $jxN72775) {
            $jcN72775 = \JR::caught($jxN72775);
            if (($jcN72775 is \java\lang\Exception)) {
                $e = $jcN72775;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'toXmlNode', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN72775;
            }
        }
    }
    public function addDomNodeInterfaces_0(): void {
        $this->addDomNodeInterface_1($this);
    }
    public function view_0(): dynamic {
        try {
            $this->addDomNodeInterfaces_0();
            return parent::view_0();
        } catch (\Throwable $jxN73487) {
            $jcN73487 = \JR::caught($jxN73487);
            if (($jcN73487 is \java\lang\Exception)) {
                $e = $jcN73487;
            $error = 'Failed to view Payment';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            return $error;
            } else {
                throw $jxN73487;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentView(): void {
    \views\generic\payment\PaymentView::jclinit();
}

