// Generated Code Do Not Modify
namespace admin\taghelpers;

class StoreFrontsRequestHelper extends \admin\taghelpers\ModifyTable {
    public dynamic $logUtil = null;
    public dynamic $abeClientInformation = null;
    public dynamic $pageContext = null;
    public dynamic $request = null;
    public dynamic $weblisketSession = null;
    public dynamic $storeName = null;
    public dynamic $modifyingStoreFrontInterface = null;
    public dynamic $portion = null;
    public static bool $jci_StoreFrontsRequestHelper = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontsRequestHelper) {
            return;
        }
        self::$jci_StoreFrontsRequestHelper = true;
    }

    public function initFields_StoreFrontsRequestHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        return $this;
    }
    public function jinit_StoreFrontsRequestHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_ModifyTable_0();
        $this->initFields_StoreFrontsRequestHelper();
        $this->pageContext = $pageContext;
        $this->request = $pageContext->getRequest_0();
        $this->weblisketSession = (new \org\allbinary\logic\communication\http\request\session\WeblisketSession())->jinit_WeblisketSession_2($hashMap, $pageContext);
        $this->portion = (new \org\allbinary\business\installer\Portion())->jinit_Portion_1($hashMap);
        $this->getFormData_0();
        return $this;
    }
    public function getFormData_0(): void {
        $this->storeName = $this->weblisketSession->getStoreName_0();
        $this->modifyingStoreFrontInterface = (new \org\allbinary\business\context\modules\storefront\StoreFront())->jinit_StoreFront_1($this->request);
    }
    public function update_0(): dynamic {
        try {
            $success = 'Updated Successfully';
            $hashMapData = $this->modifyingStoreFrontInterface->toHashMap_0();
            \org\allbinary\data\tables\context\module\storefronts\StoreFrontsEntityFactory::getInstance_0()->getStoreFrontsEntityInstance_0()->update_1($hashMapData);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'update()');
            }
            return $success;
        } catch (\Throwable $jxN73958) {
            $jcN73958 = \JR::caught($jxN73958);
            if (($jcN73958 is \java\lang\Exception)) {
                $e = $jcN73958;
            $error = 'Failed to update storefronts table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return $error;
            } else {
                throw $jxN73958;
            }
        }
    }
    public function sendStoreCreatedEmails_0(): void {
        $storeManagerEmailSubject = ('Store Manager Nofification For Store: ' . \JR::s($this->modifyingStoreFrontInterface->getName_0()));
        $adminEmailSubject = ('Admin Notification For Store: ' . \JR::s($this->modifyingStoreFrontInterface->getName_0()));
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('Store Created: ');
        $stringBuffer->append_1($this->modifyingStoreFrontInterface->getName_0());
        $stringBuffer->append_1("\n\n");
        $stringBuffer->append_1("Click here for the Admin Interface:\n");
        $stringBuffer->append_1($this->modifyingStoreFrontInterface->getCurrentHomeHostName_0());
        $stringBuffer->append_1("/admin/login.jsp\n\n");
        $stringBuffer->append_1("Goto Your Store:\n");
        $stringBuffer->append_1($this->modifyingStoreFrontInterface->getCurrentHomeHostName_0());
        $stringBuffer->append_1($this->modifyingStoreFrontInterface->getName_0());
        $stringBuffer->append_1('/index.jsp');
        $stringBuffer->append_1("\n\n");
        $stringBuffer->append_1('UserName: ');
        $stringBuffer->append_1($this->weblisketSession->getUserName_0());
        $adminEmailTextBody = $stringBuffer->toString_0();
        $adminBasicEmailInfo = (new \org\allbinary\logic\communication\smtp\info\AdminEmailInfo())->jinit_AdminEmailInfo_2($adminEmailSubject, $adminEmailTextBody);
        $storeAdminBasicEmailInfo = (new \org\allbinary\logic\communication\smtp\info\StoreEmailInfo())->jinit_StoreEmailInfo_3($this->modifyingStoreFrontInterface, $storeManagerEmailSubject, $adminEmailTextBody);
        $storeAdminEmailInfo = (new \org\allbinary\logic\communication\smtp\info\EmailInfo())->jinit_EmailInfo_1($storeAdminBasicEmailInfo);
        $adminEmailInfo = (new \org\allbinary\logic\communication\smtp\info\EmailInfo())->jinit_EmailInfo_1($adminBasicEmailInfo);
        $adminUserEmailEventHandler = \org\allbinary\logic\communication\smtp\event\handler\factory\AdminUserEmailEventHandlerSingletons::getInstance_0()->getInstance_2($this->abeClientInformation, \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$STORECREATED);
        $storeAdminUserEmailEventHandler = \org\allbinary\logic\communication\smtp\event\handler\factory\StoreAdminUserEmailEventHandlerSingletons::getInstance_0()->getInstance_3(\org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$STORECREATED, $this->abeClientInformation, $this->modifyingStoreFrontInterface);
        $storeAdminUserEmailEventHandler->receiveEmailInfo_2(\org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$STORECREATED, $storeAdminEmailInfo);
        $adminUserEmailEventHandler->receiveEmailInfo_2(\org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$STORECREATED, $adminEmailInfo);
    }
    public function install_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1('Intall StoreFront Successfully: ');
            $stringBuffer->appendint_1(\JV::intValue_0($this->portion->getCurrent_0()));
            $stringBuffer->append_1(' of ');
            $stringBuffer->appendint_1(\JV::intValue_0($this->portion->getTotal_0()));
            $success = $stringBuffer->toString_0();
            $this->modifyingStoreFrontInterface->install_2(\JV::intValue_0($this->portion->getCurrent_0()), \JV::intValue_0($this->portion->getTotal_0()));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'install()');
            }
            return $success;
        } catch (\Throwable $jxN75612) {
            $jcN75612 = \JR::caught($jxN75612);
            if (($jcN75612 is \java\lang\Exception)) {
                $e = $jcN75612;
            $error = 'Failed to Install storefront';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'install()', $e);
            }
            return $error;
            } else {
                throw $jxN75612;
            }
        }
    }
    public function insert_0(): dynamic {
        try {
            $success = 'Added Successfully';
            $values = $this->modifyingStoreFrontInterface->toVector_0();
            \org\allbinary\data\tables\context\module\storefronts\StoreFrontsEntityFactory::getInstance_0()->getStoreFrontsEntityInstance_0()->insert_1($values);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'insert()');
            }
            return $success;
        } catch (\Throwable $jxN76285) {
            $jcN76285 = \JR::caught($jxN76285);
            if (($jcN76285 is \java\lang\Exception)) {
                $e = $jcN76285;
            $error = 'Failed to add storefront';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'insert()', $e);
            }
            return $error;
            } else {
                throw $jxN76285;
            }
        }
    }
    public function delete_0(): dynamic {
        try {
            $success = 'Delete Successfully';
            \org\allbinary\data\tables\context\module\storefronts\StoreFrontsEntityFactory::getInstance_0()->getStoreFrontsEntityInstance_0()->delete_1($this->storeName);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'delete()');
            }
            return $success;
        } catch (\Throwable $jxN76766) {
            $jcN76766 = \JR::caught($jxN76766);
            if (($jcN76766 is \java\lang\Exception)) {
                $e = $jcN76766;
            $error = 'Failed to delete storefronts table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'delete()', $e);
            }
            return $error;
            } else {
                throw $jxN76766;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontsRequestHelper(): void {
    \admin\taghelpers\StoreFrontsRequestHelper::jclinit();
}

