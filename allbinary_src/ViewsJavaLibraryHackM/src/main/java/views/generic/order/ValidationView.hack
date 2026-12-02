// Generated Code Do Not Modify
namespace views\generic\order;

class ValidationView extends \views\generic\order\OrderView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_ValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_ValidationView) {
            return;
        }
        self::$jci_ValidationView = true;
    }

    public function initFields_ValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_OrderView_1($transformInfoInterface);
        $this->initFields_ValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $valid = true;
            if ((\JR::same($this->order->isIdValid_0(), false))) {
                return false;
            } else {
                $this->orderHistory = \org\allbinary\business\user\commerce\inventory\order\OrderHistoryFactory::getInstance_1($this->order->getId_0());
                if ((($this->orderHistory === null) || (\JR::same($this->orderHistory->isValid_0(), false)))) {
                    return false;
                }
                $orderItems = (new \org\allbinary\data\tables\user\commerce\inventory\order\OrderItemsEntity())->jinit_OrderItemsEntity_0();
                $this->basketReview = $orderItems->getBasketReview_1($this->order->getId_0());
                if ((($this->basketReview === null) || (\JR::same($this->basketReview->isValid_0(), false)))) {
                    return false;
                }
            }
            return $valid;
        } catch (\Throwable $jxN74197) {
            $jcN74197 = \JR::caught($jxN74197);
            if (($jcN74197 is \java\lang\Exception)) {
                $e = $jcN74197;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN74197;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if ((\JR::same($this->order->isIdValid_0(), false))) {
                $stringBuffer->append_1($this->order->getIdValidationInfo_0());
            } else {
                $this->orderHistory = \org\allbinary\business\user\commerce\inventory\order\OrderHistoryFactory::getInstance_1($this->order->getId_0());
                if ((($this->orderHistory === null) || (\JR::same($this->orderHistory->isValid_0(), false)))) {
                    $stringBuffer->append_1('Order History data error for: ');
                    $stringBuffer->append_1($this->order->getId_0());
                    $stringBuffer->append_1('<br />');
                }
                $orderItems = (new \org\allbinary\data\tables\user\commerce\inventory\order\OrderItemsEntity())->jinit_OrderItemsEntity_0();
                $this->basketReview = $orderItems->getBasketReview_1($this->order->getId_0());
                if (($this->basketReview === null)) {
                    $stringBuffer->append_1('Order Items data error - does not exist for: ');
                    $stringBuffer->append_1($this->order->getId_0());
                    $stringBuffer->append_1('<br />');
                } else if ((\JR::same($this->basketReview->isValid_0(), false))) {
                    $stringBuffer->append_1('Order Items data error - not valid for: ');
                    $stringBuffer->append_1($this->order->getId_0());
                    $stringBuffer->append_1('<br />');
                }
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN74890) {
            $jcN74890 = \JR::caught($jxN74890);
            if (($jcN74890 is \java\lang\Exception)) {
                $e = $jcN74890;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN74890;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ValidationView(): void {
    \views\generic\order\ValidationView::jclinit();
}

