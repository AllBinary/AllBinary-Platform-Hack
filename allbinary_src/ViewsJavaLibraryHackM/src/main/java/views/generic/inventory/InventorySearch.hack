// Generated Code Do Not Modify
namespace views\generic\inventory;

class InventorySearch extends \java\lang\Object_ implements \views\admin\inventory\listings\InventoryViewSearchInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $basicItemData = null;
    public dynamic $searchRequest = null;
    public static bool $jci_InventorySearch = false;

    public static function jclinit(): void {
        if (self::$jci_InventorySearch) {
            return;
        }
        self::$jci_InventorySearch = true;
    }

    public function initFields_InventorySearch(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->basicItemData = \org\allbinary\business\user\commerce\inventory\item\BasicItemData::getInstance_0();
        return $this;
    }
    public function jinit_InventorySearch_1(dynamic $searchRequest): this {
        $this->jinit_Object_0();
        $this->initFields_InventorySearch();
        $this->searchRequest = $searchRequest;
        return $this;
    }
    public function searchSingleStaticPage_0(): dynamic {
        try {
            $storeFront = $this->searchRequest->getStoreFront_0();
            $searchParams = $this->searchRequest->getParams_0();
            $columnValueHashMap = $searchParams->get_0();
            $file = (new \org\allbinary\data\tables\staticpages\StaticPagesEntity())->jinit_StaticPagesEntity_0()->getFile_2($storeFront->getName_0(), (new \org\allbinary\logic\string\regex\replace\Replace())->jinit_Replace_2('-', \org\allbinary\string\CommonSeps::getInstance_0()->SPACE)->all_1($columnValueHashMap->get_1($this->basicItemData->KEYWORDS)));
            if (\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($file)) {
                return null;
            } else {
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1($storeFront->getCurrentHostName_0());
                $stringBuffer->append_1($storeFront->getCurrentHostNamePath_0());
                $stringBuffer->append_1($storeFront->getStaticPath_0());
                $stringBuffer->append_1($file);
                $stringBuffer->append_1($this->searchRequest->getParams_0()->getEndPage_0());
                $stringBuffer->append_1(\org\allbinary\logic\io\path\AbPathData::getInstance_0()->EXTENSION_SEP);
                $stringBuffer->append_1(\org\allbinary\logic\io\InputOutputTypeData::getInstance_0()->DEFAULT);
                $filePath = (new \org\allbinary\logic\string\regex\replace\Replace())->jinit_Replace_2(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE, '%20')->all_1($stringBuffer->toString_0());
                return $filePath;
            }
        } catch (\Throwable $jxN74797) {
            $jcN74797 = \JR::caught($jxN74797);
            if (($jcN74797 is \java\lang\Exception)) {
                $e = $jcN74797;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRODUCTSEARCHLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'searchSingleStaticPage', $e);
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Failed retrieve Single Product Page Static'));
            } else {
                throw $jxN74797;
            }
        }
    }
    public function searchSingleDynamicPage_0(): dynamic {
        try {
            $str = $this->search_0();
            return $str->a[\JV::intValue_0($this->searchRequest->getParams_0()->getStartPageInt_0())];
        } catch (\Throwable $jxN75832) {
            $jcN75832 = \JR::caught($jxN75832);
            if (($jcN75832 is \java\lang\Exception)) {
                $e = $jcN75832;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRODUCTSEARCHLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'searchSingleDynamicPage', $e);
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Failed retrieve Single Product Page Dynamically'));
            } else {
                throw $jxN75832;
            }
        }
    }
    public function search_0(): dynamic {
        $abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        $inventorySearchUtil = \views\generic\inventory\InventorySearchUtil::getInstance_0();
        $vector = $inventorySearchUtil->getBasicItemIdColumn_1($this->searchRequest);
        return $inventorySearchUtil->search_3($abeClientInformation, $this->searchRequest, $vector);
    }
    public function getProduct_1(dynamic $product): dynamic {
        $abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        return \views\generic\inventory\InventorySearchProductUtil::getInstance_0()->getProduct_3($abeClientInformation, $this->searchRequest, $product);
    }
}

<<__DynamicallyCallable>>
function jclinit_InventorySearch(): void {
    \views\generic\inventory\InventorySearch::jclinit();
}

