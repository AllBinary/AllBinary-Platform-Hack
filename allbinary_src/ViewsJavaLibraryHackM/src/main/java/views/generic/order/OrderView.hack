// Generated Code Do Not Modify
namespace views\generic\order;

class OrderView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $request = null;
    public dynamic $order = null;
    public dynamic $orderHistory = null;
    public dynamic $basketReview = null;
    public static bool $jci_OrderView = false;

    public static function jclinit(): void {
        if (self::$jci_OrderView) {
            return;
        }
        self::$jci_OrderView = true;
    }

    public function initFields_OrderView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_OrderView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_OrderView();
        $this->request = $this->getPageContext_0()->getRequest_0();
        $this->getFormData_0();
        return $this;
    }
    public function getFormData_0(): void {
        $id = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderData::$ID);
        if (($id === null)) {
            $id = $this->getWeblisketSession_0()->getOrder_0()->getId_0();
        }
        $this->order = (new \org\allbinary\business\user\commerce\inventory\order\Order())->jinit_Order_1((new \org\allbinary\business\user\commerce\inventory\basket\Basket())->jinit_Basket_0());
        $this->order->setId_1($id);
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            $orderHistoryNode = $this->orderHistory->toXmlNode_1($document);
            $node = $document->createElement_1($this->orderHistory->getPaymentMethod_0());
            $orderHistoryNode->appendChild_1($this->basketReview->toXmlNode_1($document));
            $node->appendChild_1($orderHistoryNode);
            return $node;
        } catch (\Throwable $jxN72673) {
            $jcN72673 = \JR::caught($jxN72673);
            if (($jcN72673 is \java\lang\Exception)) {
                $e = $jcN72673;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->XSLLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'toXmlNode', $e);
            }
            return null;
            } else {
                throw $jxN72673;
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
        } catch (\Throwable $jxN73172) {
            $jcN73172 = \JR::caught($jxN73172);
            if (($jcN73172 is \java\lang\Exception)) {
                $e = $jcN73172;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN73172;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderView(): void {
    \views\generic\order\OrderView::jclinit();
}

