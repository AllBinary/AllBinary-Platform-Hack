// Generated Code Do Not Modify
namespace taghelpers;

class InventoryHelper extends \admin\taghelpers\TagHelper {
    public dynamic $logUtil = null;
    public dynamic $basicItemData = null;
    public dynamic $weblisketSession = null;
    public dynamic $response = null;
    public dynamic $request = null;
    public dynamic $streetAddress = null;
    public dynamic $id = null;
    public dynamic $searchRequest = null;
    public static bool $jci_InventoryHelper = false;

    public static function jclinit(): void {
        if (self::$jci_InventoryHelper) {
            return;
        }
        self::$jci_InventoryHelper = true;
    }

    public function initFields_InventoryHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->basicItemData = \org\allbinary\business\user\commerce\inventory\item\BasicItemData::getInstance_0();
        return $this;
    }
    public function jinit_InventoryHelper_2(dynamic $propertiesHashMap, dynamic $pageContext): this {
        $this->jinit_TagHelper_0();
        $this->initFields_InventoryHelper();
        $this->response = $pageContext->getResponse_0();
        $this->request = $pageContext->getRequest_0();
        $storeName = $propertiesHashMap->get_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME);
        $xslFile = $propertiesHashMap->get_1(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->TEMPLATEFILENAME);
        if (($storeName !== null)) {
            $storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($storeName);
            $contentType = \org\allbinary\logic\communication\http\AcceptableResponseGenerator::getInstance_0()->get_1($this->request);
            $searchParams = (new \org\allbinary\logic\control\search\SearchParams())->jinit_SearchParams_1($this->request);
            $this->searchRequest = (new \org\allbinary\logic\control\search\SearchRequest())->jinit_SearchRequest_6($storeFrontInterface, $searchParams, $xslFile, $contentType, $propertiesHashMap, $pageContext);
        }
        $this->getFormData_0();
        return $this;
    }
    public function getFormData_0(): void {
        $this->id = $this->request->getParameter_1($this->basicItemData->ID);
    }
    public function viewSummary_0(): dynamic {
        try {
            $inventoryViewSearchInterface = \views\admin\inventory\listings\InventoryViewFactory::getInstance_1($this->searchRequest);
            $result = $inventoryViewSearchInterface->getProduct_1($this->id);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3('Successfull Inventory View Summary', $this, 'viewSummary()');
            }
            return $result;
        } catch (\Throwable $jxN73068) {
            $jcN73068 = \JR::caught($jxN73068);
            if (($jcN73068 is \java\lang\Exception)) {
                $e = $jcN73068;
            $error = 'Failed to View Summary';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'viewSummary()', $e);
            }
            return ((((\JR::s($error) . '<br>') . 'Exception: ') . \JR::str($e)) . '<br>');
            } else {
                throw $jxN73068;
            }
        }
    }
    public function search_0(): dynamic {
        try {
            $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
            $keywords = $this->searchRequest->getParams_0()->get_0()->get_1($this->basicItemData->KEYWORDS);
            if ((($keywords === null) || (\JS::compareTo_1($keywords, $stringUtil->EMPTY_STRING) == 0))) {
                return 'Please enter a keyword in the search field above the Search button.';
            }
            $inventoryViewSearchInterface = \views\admin\inventory\listings\InventoryViewFactory::getInstance_1($this->searchRequest);
            $result = $inventoryViewSearchInterface->searchSingleDynamicPage_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3('Successful Inventory Dynamic Search', $this, 'searchSingleDynamicPage()');
            }
            return $result;
        } catch (\Throwable $jxN73571) {
            $jcN73571 = \JR::caught($jxN73571);
            if (($jcN73571 is \java\lang\Exception)) {
                $e = $jcN73571;
            $error = 'Failed to search Inventory by keyword';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'searchSingleDynamicPage()', $e);
            }
            return ((((\JR::s($error) . '<br>') . 'Exception: ') . \JR::str($e)) . '<br>');
            } else {
                throw $jxN73571;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InventoryHelper(): void {
    \taghelpers\InventoryHelper::jclinit();
}

