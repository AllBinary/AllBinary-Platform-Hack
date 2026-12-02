// Generated Code Do Not Modify
namespace views\generic\inventory;

class InventorySearchProductUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $ITEM_NOT_FOUND = null;
    public static bool $jci_InventorySearchProductUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_InventorySearchProductUtil) {
            return;
        }
        self::$jci_InventorySearchProductUtil = true;
        self::$instance = (new \views\generic\inventory\InventorySearchProductUtil())->jinit_InventorySearchProductUtil_0();
    }

    public function initFields_InventorySearchProductUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->ITEM_NOT_FOUND = 'Item Not Found.';
        return $this;
    }

    public function jinit_InventorySearchProductUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InventorySearchProductUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getProduct_3(dynamic $abeClientInformation, dynamic $searchRequest, dynamic $product): dynamic {
        try {
            $inventoryEntityInterface = \org\allbinary\data\tables\user\commerce\inventory\item\InventoryEntityFactory::getInstance_0()->getInventoryEntityInstance_0();
            $itemInterface = $inventoryEntityInterface->getItem_1($product);
            if (($itemInterface !== null)) {
                $viewDocumentInterface = \org\allbinary\logic\visual\transform\data\TransformStoreDocumentFactory::getInstance_1($searchRequest);
                $viewDocumentInterface->getBaseNode_0()->appendChild_1((new \org\allbinary\business\user\commerce\inventory\item\BasicItemView())->jinit_BasicItemView_2($itemInterface, (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0())->toXmlNode_1($viewDocumentInterface->getDoc_0()));
                $success = \org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($viewDocumentInterface->getDoc_0());
                $outputStr = (new \org\allbinary\logic\visual\transform\StoreTransformer())->jinit_StoreTransformer_2($abeClientInformation, (new \org\allbinary\logic\visual\transform\info\TransformInfoHttpSearch())->jinit_TransformInfoHttpSearch_1($searchRequest))->translate_1($success);
                return $outputStr;
            } else {
                return $this->ITEM_NOT_FOUND;
            }
        } catch (\Throwable $jxN75711) {
            $jcN75711 = \JR::caught($jxN75711);
            if (($jcN75711 is \java\lang\Exception)) {
                $e = $jcN75711;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRODUCTSEARCHLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'getProduct', $e);
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Failed to getProduct'));
            } else {
                throw $jxN75711;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InventorySearchProductUtil(): void {
    \views\generic\inventory\InventorySearchProductUtil::jclinit();
}

