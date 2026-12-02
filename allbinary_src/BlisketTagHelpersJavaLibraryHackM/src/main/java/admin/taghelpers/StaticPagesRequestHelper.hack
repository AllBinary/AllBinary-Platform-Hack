// Generated Code Do Not Modify
namespace admin\taghelpers;

class StaticPagesRequestHelper extends \org\allbinary\business\context\AbContext implements \admin\taghelpers\TagHelperInterface {
    public dynamic $logUtil = null;
    public dynamic $abeClientInformation = null;
    public dynamic $request = null;
    public dynamic $storeName = null;
    public dynamic $searchParams = null;
    public dynamic $xslFile = null;
    public static bool $jci_StaticPagesRequestHelper = false;

    public static function jclinit(): void {
        if (self::$jci_StaticPagesRequestHelper) {
            return;
        }
        self::$jci_StaticPagesRequestHelper = true;
    }

    public function initFields_StaticPagesRequestHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        return $this;
    }
    public function jinit_StaticPagesRequestHelper_2(dynamic $propertiesHashMap, dynamic $pageContext): this {
        $this->jinit_AbContext_2($propertiesHashMap, $pageContext);
        $this->initFields_StaticPagesRequestHelper();
        $this->request = $pageContext->getRequest_0();
        $this->xslFile = $propertiesHashMap->get_1(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->TEMPLATEFILENAME);
        $this->getFormData_0();
        return $this;
    }
    public function getFormData_0(): void {
        $this->storeName = $this->request->getParameter_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME);
        $this->searchParams = (new \org\allbinary\logic\control\search\SearchParams())->jinit_SearchParams_1($this->request);
    }
    public function email_0(): void {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
                $this->logUtil->putF_3('Generated Static Pages Notification Email', $this, 'email');
            }
            $storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($this->storeName);
            $adminEmailSubject = 'Generated Static Pages Email Notification';
            $adminEmailTextBody = ('Generated static pages for store: ' . \JR::s($this->storeName));
            $adminBasicEmailInfo = (new \org\allbinary\logic\communication\smtp\info\AdminEmailInfo())->jinit_AdminEmailInfo_2($adminEmailSubject, $adminEmailTextBody);
            $storeAdminBasicEmailInfo = (new \org\allbinary\logic\communication\smtp\info\StoreEmailInfo())->jinit_StoreEmailInfo_3($storeFrontInterface, $adminEmailSubject, $adminEmailTextBody);
            $storeAdminEmailInfo = (new \org\allbinary\logic\communication\smtp\info\EmailInfo())->jinit_EmailInfo_1($storeAdminBasicEmailInfo);
            $adminEmailInfo = (new \org\allbinary\logic\communication\smtp\info\EmailInfo())->jinit_EmailInfo_1($adminBasicEmailInfo);
            $adminUserEmailEventHandler = \org\allbinary\logic\communication\smtp\event\handler\factory\AdminUserEmailEventHandlerSingletons::getInstance_0()->getInstance_2($this->abeClientInformation, \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$STOREGENERATINGSTATICPAGES);
            $storeAdminUserEmailEventHandler = \org\allbinary\logic\communication\smtp\event\handler\factory\StoreAdminUserEmailEventHandlerSingletons::getInstance_0()->getInstance_3(\org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$STOREGENERATINGSTATICPAGES, $this->abeClientInformation, $storeFrontInterface);
            $storeAdminUserEmailEventHandler->receiveEmailInfo_2(\org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$STOREGENERATINGSTATICPAGES, $storeAdminEmailInfo);
            $adminUserEmailEventHandler->receiveEmailInfo_2(\org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$STOREGENERATINGSTATICPAGES, $adminEmailInfo);
        } catch (\Throwable $jxN74098) {
            $jcN74098 = \JR::caught($jxN74098);
            if (($jcN74098 is \java\lang\Exception)) {
                $e = $jcN74098;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'email', $e);
            }
            } else {
                throw $jxN74098;
            }
        }
    }
    public function generateStaticPages_0(): dynamic {
        try {
            $contentType = \org\allbinary\logic\communication\http\AcceptableResponseGenerator::getInstance_0()->get_1($this->request);
            $searchRequest = (new \org\allbinary\logic\control\search\SearchRequest())->jinit_SearchRequest_6(null, $this->searchParams, $this->xslFile, $contentType, $this->getPropertiesHashMap_0(), $this->getPageContext_0());
            $success = \views\admin\inventory\listings\ProductListingFactory::getInstance_1($searchRequest)->generateAll_1($this->storeName);
            $this->email_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'generateStaticPages()');
            }
            return $success;
        } catch (\Throwable $jxN75049) {
            $jcN75049 = \JR::caught($jxN75049);
            if (($jcN75049 is \java\lang\Exception)) {
                $e = $jcN75049;
            $error = 'Failed to generate staticpages table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'generateStaticPages()', $e);
            }
            return $error;
            } else {
                throw $jxN75049;
            }
        }
    }
    public function makePublic_0(): dynamic {
        try {
            $storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($this->storeName);
            $fromAbPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2((\JR::s($storeFrontInterface->getTestHtmlPath_0()) . \JR::s($storeFrontInterface->getStaticPath_0())), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
            $toAbPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2((((\JR::s(\org\allbinary\globals\URLGLOBALS::getWebappPath_0()) . \JR::s($storeFrontInterface->getName_0())) . \JR::s(\org\allbinary\logic\io\path\AbPathData::getInstance_0()->SEPARATOR)) . \JR::s($storeFrontInterface->getStaticPath_0())), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
            \org\allbinary\logic\io\file\FileUtil::getInstance_0()->copy_2($fromAbPath, $toAbPath);
            $success = 'Made Public';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'makePublic()');
            }
            return $success;
        } catch (\Throwable $jxN75659) {
            $jcN75659 = \JR::caught($jxN75659);
            if (($jcN75659 is \java\lang\Exception)) {
                $e = $jcN75659;
            $error = 'Failed to makePublic';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'makePublic()', $e);
            }
            return $error;
            } else {
                throw $jxN75659;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StaticPagesRequestHelper(): void {
    \admin\taghelpers\StaticPagesRequestHelper::jclinit();
}

