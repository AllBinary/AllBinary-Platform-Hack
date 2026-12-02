// Generated Code Do Not Modify
namespace views\generic\basket;

class BasketView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $request = null;
    public static bool $jci_BasketView = false;

    public static function jclinit(): void {
        if (self::$jci_BasketView) {
            return;
        }
        self::$jci_BasketView = true;
    }

    public function initFields_BasketView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasketView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_BasketView();
        $this->request = $this->getPageContext_0()->getRequest_0();
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            $inventoryEntity = \org\allbinary\data\tables\user\commerce\inventory\item\InventoryEntityFactory::getInstance_0()->getInventoryEntityInstance_0();
            $basketInterface = $this->getWeblisketSession_0()->getOrder_0()->getBasket_0();
            $basketNode = $document->createElement_1(\org\allbinary\business\user\commerce\inventory\basket\BasketData::$BASKET);
            $itemsAndNumberInBasket = $basketInterface->getItems_0();
            $numberOfResults = 1;
            $items = $itemsAndNumberInBasket->keySet_0();
            $productArray = $items->toArray_0();
            $size = \JR::alen($productArray);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $product = \JR::newString($productArray->a[$index]);
                $itemInterface = $inventoryEntity->getItem_1($product);
                if (($itemInterface !== null)) {
                    $basicItemView = (new \org\allbinary\business\user\commerce\inventory\item\BasicItemView())->jinit_BasicItemView_2($itemInterface, (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0());
                    $node = $basicItemView->toXmlNode_1($document);
                    $numberInBasket = \JV::toString_0($basketInterface->getNumberOf_1($product));
                    $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\business\user\commerce\inventory\basket\BasketData::$ITEMTOTALINBASKET, $numberInBasket));
                    $itemPrice = $itemInterface->getPrice_0();
                    $itemTotal = (new \org\allbinary\business\user\commerce\money\Money())->jinit_Money_1($itemPrice);
                    $itemTotal->multiply_1(\JV::intValue_0($basketInterface->getNumberOf_1($product)));
                    $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\business\user\commerce\inventory\basket\BasketData::$ITEMTOTAL, $itemTotal->toString_0()));
                    $basketNode->appendChild_1($node);
                } else {
                    $this->logUtil->putF_3(('Product Failed: ' . \JR::s($product)), $this, 'toXmlNode');
                }
                $numberOfResults = \JR::i32($numberOfResults + 1);
            }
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
        } catch (\Throwable $jxN74934) {
            $jcN74934 = \JR::caught($jxN74934);
            if (($jcN74934 is \java\lang\Exception)) {
                $e = $jcN74934;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->XSLLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'toXmlNode', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN74934;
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
        } catch (\Throwable $jxN77029) {
            $jcN77029 = \JR::caught($jxN77029);
            if (($jcN77029 is \java\lang\Exception)) {
                $e = $jcN77029;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN77029;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasketView(): void {
    \views\generic\basket\BasketView::jclinit();
}

