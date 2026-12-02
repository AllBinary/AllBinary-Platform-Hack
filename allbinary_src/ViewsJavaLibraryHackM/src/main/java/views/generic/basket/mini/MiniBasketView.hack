// Generated Code Do Not Modify
namespace views\generic\basket\mini;

class MiniBasketView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public static bool $jci_MiniBasketView = false;

    public static function jclinit(): void {
        if (self::$jci_MiniBasketView) {
            return;
        }
        self::$jci_MiniBasketView = true;
    }

    public function initFields_MiniBasketView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_MiniBasketView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_MiniBasketView();
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            $basketInterface = $this->getWeblisketSession_0()->getOrder_0()->getBasket_0();
            $basketNode = $document->createElement_1(\org\allbinary\business\user\commerce\inventory\basket\BasketData::$BASKET);
            $totalNumberNode = $document->createElement_1(\org\allbinary\logic\control\search\SearchData::$TOTAL_NUMBER_ITEMS);
            $totalNumberTextNode = $document->createTextNode_1(\JV::toString_0($basketInterface->getNumberOfItems_0()));
            $totalNumberNode->appendChild_1($totalNumberTextNode);
            $totalWeightNode = $document->createElement_1(\org\allbinary\business\user\commerce\inventory\basket\BasketData::$TOTALWEIGHT);
            $totalWeightTextNode = $document->createTextNode_1(\JS::toString_0($basketInterface->getTotalWeight_0()));
            $totalWeightNode->appendChild_1($totalWeightTextNode);
            $subTotalNode = $document->createElement_1(\org\allbinary\business\user\commerce\inventory\basket\BasketData::$SUBTOTAL);
            $subTotalTextNode = $document->createTextNode_1(\JV::toString_0($basketInterface->getSubTotal_0()));
            $subTotalNode->appendChild_1($subTotalTextNode);
            $basketNode->appendChild_1($totalNumberNode);
            $basketNode->appendChild_1($totalWeightNode);
            $basketNode->appendChild_1($subTotalNode);
            return $basketNode;
        } catch (\Throwable $jxN70605) {
            $jcN70605 = \JR::caught($jxN70605);
            if (($jcN70605 is \java\lang\Exception)) {
                $e = $jcN70605;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->XSLLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'toXmlNode', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70605;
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
        } catch (\Throwable $jxN71616) {
            $jcN71616 = \JR::caught($jxN71616);
            if (($jcN71616 is \java\lang\Exception)) {
                $e = $jcN71616;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71616;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_MiniBasketView(): void {
    \views\generic\basket\mini\MiniBasketView::jclinit();
}

