// Generated Code Do Not Modify
namespace admin\taghelpers;

class QuoteHelper extends \admin\taghelpers\BasicTable {
    public dynamic $logUtil = null;
    public dynamic $abeClientInformation = null;
    public dynamic $weblisketSession = null;
    public dynamic $storeFrontInterface = null;
    public dynamic $portion = null;
    public static bool $jci_QuoteHelper = false;

    public static function jclinit(): void {
        if (self::$jci_QuoteHelper) {
            return;
        }
        self::$jci_QuoteHelper = true;
    }

    public function initFields_QuoteHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        return $this;
    }
    public function jinit_QuoteHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_BasicTable_0();
        $this->initFields_QuoteHelper();
        $storeName = $hashMap->get_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME);
        if (($storeName !== null)) {
            $this->storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($storeName);
        } else {
            $this->storeFrontInterface = (new \org\allbinary\business\context\modules\storefront\StoreFront())->jinit_StoreFront_0();
        }
        $this->weblisketSession = (new \org\allbinary\logic\communication\http\request\session\WeblisketSession())->jinit_WeblisketSession_2($hashMap, $pageContext);
        $this->portion = (new \org\allbinary\business\installer\Portion())->jinit_Portion_1($hashMap);
        return $this;
    }
    public function emailUser_1(dynamic $quoteRequest): void {
        $user = \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->getUser_1($quoteRequest->getUserName_0());
        $userEmailSubject = 'Quote Request Receipt';
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('This is just a verification email. ');
        $stringBuffer->append_1('We usually respond to quote request within 24 hours.');
        $stringBuffer->append_1("\n\nThank You For Your Business.");
        $userEmailTextBody = $stringBuffer->toString_0();
        $basicEmailInfo = (new \org\allbinary\logic\communication\smtp\info\StoreEmailInfo())->jinit_StoreEmailInfo_3($this->storeFrontInterface, $userEmailSubject, $userEmailTextBody);
        $emailInfo = (new \org\allbinary\logic\communication\smtp\info\EmailInfo())->jinit_EmailInfo_1($basicEmailInfo);
        $userEmailEventHandler = \org\allbinary\logic\communication\smtp\event\handler\factory\UserEmailEventHandlerSingletons::getInstance_0()->getInstance_3($this->abeClientInformation, \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$QUOTEREQUEST, $user);
        $userEmailEventHandler->receiveEmailInfo_2(\org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$QUOTEREQUEST, $emailInfo);
    }
    public function emailAdmins_1(dynamic $quoteRequest): void {
        $adminEmailSubject = 'Quote Request';
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1("\nUserName: ");
        $stringBuffer->append_1($quoteRequest->getUserName_0());
        $stringBuffer->append_1("\nProject Info: \n");
        $stringBuffer->append_1($quoteRequest->getProjectInfo_0());
        $stringBuffer->append_1("\nUser Comments: \n");
        $stringBuffer->append_1($quoteRequest->getUserComments_0());
        $stringBuffer->append_1("\nBudget: \n");
        $stringBuffer->append_1($quoteRequest->getBudget_0());
        $stringBuffer->append_1("\nTime Frame: \n");
        $stringBuffer->append_1($quoteRequest->getTimeFrame_0());
        $stringBuffer->append_1("\nComments: \n");
        $stringBuffer->append_1($quoteRequest->getComments_0());
        $adminEmailTextBody = $stringBuffer->toString_0();
        $basicEmailInfo = (new \org\allbinary\logic\communication\smtp\info\StoreEmailInfo())->jinit_StoreEmailInfo_3($this->storeFrontInterface, $adminEmailSubject, $adminEmailTextBody);
        $emailInfo = (new \org\allbinary\logic\communication\smtp\info\EmailInfo())->jinit_EmailInfo_1($basicEmailInfo);
        $storeAdminUserEmailEventHandler = \org\allbinary\logic\communication\smtp\event\handler\factory\AdminUserEmailEventHandlerSingletons::getInstance_0()->getInstance_2($this->abeClientInformation, \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$QUOTEREQUEST);
        $adminUserEmailEventHandler = \org\allbinary\logic\communication\smtp\event\handler\factory\StoreAdminUserEmailEventHandlerSingletons::getInstance_0()->getInstance_3(\org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$QUOTEREQUEST, $this->abeClientInformation, $this->storeFrontInterface);
        $storeAdminUserEmailEventHandler->receiveEmailInfo_2(\org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$QUOTEREQUEST, $emailInfo);
        $adminUserEmailEventHandler->receiveEmailInfo_2(\org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$QUOTEREQUEST, $emailInfo);
    }
    public function email_0(): dynamic {
        try {
            $quoteRequestEntity = \org\allbinary\data\tables\user\quoterequest\QuoteRequestEntityFactory::getInstance_0()->getQuoteRequestEntityInstance_0();
            $userName = $this->weblisketSession->getUserName_0();
            $vector = $quoteRequestEntity->getIds_1($userName);
            $id = 0;
            $size = $vector->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $nextId = \JN::intValue_0(($vector->get_1($index)));
                if (($id < $nextId)) {
                    $id = $nextId;
                }
            }
            $quoteRequest = $quoteRequestEntity->get_2($userName, $id);
            if (($quoteRequest !== null)) {
                $this->emailUser_1($quoteRequest);
                $this->emailAdmins_1($quoteRequest);
                return 'Thank You For Your Business.<p/>';
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Quote Request'));
            }
        } catch (\Throwable $jxN79246) {
            $jcN79246 = \JR::caught($jxN79246);
            if (($jcN79246 is \java\lang\Exception)) {
                $e = $jcN79246;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'email', $e);
            }
            return 'Thank You For Your Business.<p>';
            } else {
                throw $jxN79246;
            }
        }
    }
    public function drop_0(): dynamic {
        try {
            $success = \org\allbinary\data\tables\user\quoterequest\QuoteRequestEntityFactory::getInstance_0()->getQuoteRequestEntityInstance_0()->dropTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, $this->commonStrings->DROP);
            }
            return $success;
        } catch (\Throwable $jxN80093) {
            $jcN80093 = \JR::caught($jxN80093);
            if (($jcN80093 is \java\lang\Exception)) {
                $e = $jcN80093;
            $error = 'Failed to drop QuoteRequest table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN80093;
            }
        }
    }
    public function create_0(): dynamic {
        try {
            $success = \org\allbinary\data\tables\user\quoterequest\QuoteRequestEntityFactory::getInstance_0()->getQuoteRequestEntityInstance_0()->createTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'create()');
            }
            return $success;
        } catch (\Throwable $jxN80535) {
            $jcN80535 = \JR::caught($jxN80535);
            if (($jcN80535 is \java\lang\Exception)) {
                $e = $jcN80535;
            $error = 'Failed to create new QuoteRequest table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN80535;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->restoreTable_2(\org\allbinary\data\tables\user\quoterequest\QuoteRequestEntityFactory::getInstance_0()->getQuoteRequestEntityInstance_0(), $this->portion);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'restore()');
            }
            return $result;
        } catch (\Throwable $jxN80947) {
            $jcN80947 = \JR::caught($jxN80947);
            if (($jcN80947 is \java\lang\Exception)) {
                $e = $jcN80947;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN80947;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->backupTable_1(\org\allbinary\data\tables\user\quoterequest\QuoteRequestEntityFactory::getInstance_0()->getQuoteRequestEntityInstance_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $result;
        } catch (\Throwable $jxN81431) {
            $jcN81431 = \JR::caught($jxN81431);
            if (($jcN81431 is \java\lang\Exception)) {
                $e = $jcN81431;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN81431;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_QuoteHelper(): void {
    \admin\taghelpers\QuoteHelper::jclinit();
}

