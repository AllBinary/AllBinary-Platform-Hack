// Generated Code Do Not Modify
namespace org\allbinary\business\installer;

class InitDbCrypted extends \org\allbinary\logic\communication\sql\AbDatabaseManagement {
    public dynamic $logUtil = null;
    public dynamic $userDbInitInfo = null;
    public dynamic $inventoryDbInitInfo = null;
    public dynamic $historyDbInitInfo = null;
    public dynamic $staticpagesDbInitInfo = null;
    public dynamic $logDbInitInfo = null;
    public dynamic $SQL_FILE = null;
    public static bool $jci_InitDbCrypted = false;

    public static function jclinit(): void {
        if (self::$jci_InitDbCrypted) {
            return;
        }
        self::$jci_InitDbCrypted = true;
    }

    public function initFields_InitDbCrypted(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->SQL_FILE = 'initWeblisket.sql';
        return $this;
    }
    public function jinit_InitDbCrypted_1(dynamic $databaseConnectionInfoInterface): this {
        $this->jinit_AbDatabaseManagement_1($databaseConnectionInfoInterface);
        $this->initFields_InitDbCrypted();
        return $this;
    }
    public function addUsers_0(): dynamic {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->METHOD_ADD_USERS);
            $this->userDbInitInfo = (new \org\allbinary\business\init\db\UserDbInitInfo())->jinit_UserDbInitInfo_0();
            $this->inventoryDbInitInfo = (new \org\allbinary\business\init\db\InventoryDbInitInfo())->jinit_InventoryDbInitInfo_0();
            $this->historyDbInitInfo = (new \org\allbinary\business\init\db\HistoryDbInitInfo())->jinit_HistoryDbInitInfo_0();
            $this->staticpagesDbInitInfo = (new \org\allbinary\business\init\db\StaticPagesDbInitInfo())->jinit_StaticPagesDbInitInfo_0();
            $this->logDbInitInfo = (new \org\allbinary\business\init\db\LogDbInitInfo())->jinit_LogDbInitInfo_0();
            $CUSTOMERDB = $this->userDbInitInfo->getName_0();
            $CUSTOMERDBUSER = $this->userDbInitInfo->getUserName_0();
            $CUSTOMERDBPASSWORD = $this->userDbInitInfo->getPassword_0();
            if ((!$this->addDbUser_3($CUSTOMERDB, $CUSTOMERDBUSER, $CUSTOMERDBPASSWORD))) {
                $this->logUtil->putF_3((\JR::str($this->UNABLE_TO_CREATE_USER) . \JR::s($CUSTOMERDBUSER)), $this, $this->METHOD_ADD_USERS);
                return false;
            }
            $INVENTORYDB = $this->inventoryDbInitInfo->getName_0();
            $INVENTORYDBUSER = $this->inventoryDbInitInfo->getUserName_0();
            $INVENTORYDBPASSWORD = $this->inventoryDbInitInfo->getPassword_0();
            if ((!$this->addDbUser_3($INVENTORYDB, $INVENTORYDBUSER, $INVENTORYDBPASSWORD))) {
                $this->logUtil->putF_3((\JR::str($this->UNABLE_TO_CREATE_USER) . \JR::s($INVENTORYDBUSER)), $this, $this->METHOD_ADD_USERS);
                return false;
            }
            $HISTORYDB = $this->historyDbInitInfo->getName_0();
            $HISTORYDBUSER = $this->historyDbInitInfo->getUserName_0();
            $HISTORYDBPASSWORD = $this->historyDbInitInfo->getPassword_0();
            if ((!$this->addDbUser_3($HISTORYDB, $HISTORYDBUSER, $HISTORYDBPASSWORD))) {
                $this->logUtil->putF_3((\JR::str($this->UNABLE_TO_CREATE_USER) . \JR::s($HISTORYDBUSER)), $this, $this->METHOD_ADD_USERS);
                return false;
            }
            $STATICPAGESDB = $this->staticpagesDbInitInfo->getName_0();
            $STATICPAGESDBUSER = $this->staticpagesDbInitInfo->getUserName_0();
            $STATICPAGESDBPASSWORD = $this->staticpagesDbInitInfo->getPassword_0();
            if ((!$this->addDbUser_3($STATICPAGESDB, $STATICPAGESDBUSER, $STATICPAGESDBPASSWORD))) {
                $this->logUtil->putF_3((\JR::str($this->UNABLE_TO_CREATE_USER) . \JR::s($STATICPAGESDBUSER)), $this, $this->METHOD_ADD_USERS);
                return false;
            }
            $LOGDB = $this->logDbInitInfo->getName_0();
            $LOGDBUSER = $this->logDbInitInfo->getUserName_0();
            $LOGDBPASSWORD = $this->logDbInitInfo->getPassword_0();
            if ((!$this->addDbUser_3($LOGDB, $LOGDBUSER, $LOGDBPASSWORD))) {
                $this->logUtil->putF_3((\JR::str($this->UNABLE_TO_CREATE_USER) . \JR::s($LOGDBUSER)), $this, $this->METHOD_ADD_USERS);
                return false;
            }
            $this->logUtil->putF_3($this->commonStrings->END, $this, $this->METHOD_ADD_USERS);
            return true;
        } catch (\Throwable $jxN76053) {
            $jcN76053 = \JR::caught($jxN76053);
            if (($jcN76053 is \java\lang\Exception)) {
                $e = $jcN76053;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->METHOD_ADD_USERS, $e);
            return true;
            } else {
                throw $jxN76053;
            }
        }
    }
    public function addDatabases_0(): dynamic {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->METHOD_ADD_DATABASES);
            $this->userDbInitInfo = (new \org\allbinary\business\init\db\UserDbInitInfo())->jinit_UserDbInitInfo_0();
            $this->inventoryDbInitInfo = (new \org\allbinary\business\init\db\InventoryDbInitInfo())->jinit_InventoryDbInitInfo_0();
            $this->historyDbInitInfo = (new \org\allbinary\business\init\db\HistoryDbInitInfo())->jinit_HistoryDbInitInfo_0();
            $this->staticpagesDbInitInfo = (new \org\allbinary\business\init\db\StaticPagesDbInitInfo())->jinit_StaticPagesDbInitInfo_0();
            $this->logDbInitInfo = (new \org\allbinary\business\init\db\LogDbInitInfo())->jinit_LogDbInitInfo_0();
            $CUSTOMERDB = $this->userDbInitInfo->getName_0();
            if ((!$this->addDb_1($CUSTOMERDB))) {
                $this->logUtil->putF_3((\JR::str($this->UNABLE_TO_CREATE_DATABASE) . \JR::s($CUSTOMERDB)), $this, $this->METHOD_ADD_DATABASES);
                return false;
            }
            $INVENTORYDB = $this->inventoryDbInitInfo->getName_0();
            if ((!$this->addDb_1($INVENTORYDB))) {
                $this->logUtil->putF_3((\JR::str($this->UNABLE_TO_CREATE_DATABASE) . \JR::s($INVENTORYDB)), $this, $this->METHOD_ADD_DATABASES);
                return false;
            }
            $HISTORYDB = $this->historyDbInitInfo->getName_0();
            if ((!$this->addDb_1($HISTORYDB))) {
                $this->logUtil->putF_3((\JR::str($this->UNABLE_TO_CREATE_DATABASE) . \JR::s($HISTORYDB)), $this, $this->METHOD_ADD_DATABASES);
                return false;
            }
            $STATICPAGESDB = $this->staticpagesDbInitInfo->getName_0();
            if ((!$this->addDb_1($STATICPAGESDB))) {
                $this->logUtil->putF_3((\JR::str($this->UNABLE_TO_CREATE_DATABASE) . \JR::s($STATICPAGESDB)), $this, $this->METHOD_ADD_DATABASES);
                return false;
            }
            $LOGDB = $this->logDbInitInfo->getName_0();
            if ((!$this->addDb_1($LOGDB))) {
                $this->logUtil->putF_3((\JR::str($this->UNABLE_TO_CREATE_DATABASE) . \JR::s($LOGDB)), $this, $this->METHOD_ADD_DATABASES);
                return false;
            }
            $file = \org\allbinary\logic\io\file\FileFactory::getInstance_0()->getInstance_1($this->SQL_FILE);
            $file->createNewFile_0();
            $idOutData = \org\allbinary\logic\io\DataOutputStreamFactory::getInstance_0()->getInstanceForAbFile_1($file);
            $idOutData->writeBytes_1(\JV::toString_0($this->sqlCommandLog));
            return true;
        } catch (\Throwable $jxN77895) {
            $jcN77895 = \JR::caught($jxN77895);
            if (($jcN77895 is \java\lang\Exception)) {
                $e = $jcN77895;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->METHOD_ADD_DATABASES, $e);
            return true;
            } else {
                throw $jxN77895;
            }
        }
    }
    public function addTables_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->METHOD_ADD_TABLES);
            $stringBuffer->append_1(\org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->createTable_0());
            $stringBuffer->append_1(\org\allbinary\data\tables\context\module\storefronts\StoreFrontsEntityFactory::getInstance_0()->getStoreFrontsEntityInstance_0()->createTable_0());
            $stringBuffer->append_1(\org\allbinary\data\tables\user\address\billing\BillingAddressesEntityFactory::getInstance_0()->getInstance_1($this->stringUtil->EMPTY_STRING)->createTable_0());
            $stringBuffer->append_1(\org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntityFactory::getInstance_0()->getInstance_1($this->stringUtil->EMPTY_STRING)->createTable_0());
            $stringBuffer->append_1(\org\allbinary\data\tables\user\commerce\money\payment\PaymentEntityFactory::getInstance_0()->getPaymentEntityInstance_0()->createTable_0());
            $stringBuffer->append_1(\org\allbinary\data\tables\user\quoterequest\QuoteRequestEntityFactory::getInstance_0()->getQuoteRequestEntityInstance_0()->createTable_0());
            $stringBuffer->append_1(\org\allbinary\data\tables\user\commerce\inventory\order\OrderHistoryEntityFactory::getInstance_0()->createTable_0());
            $stringBuffer->append_1(\org\allbinary\data\tables\user\commerce\inventory\order\OrderItemsEntityFactory::getInstance_0()->createTable_0());
            $stringBuffer->append_1(\org\allbinary\data\tables\user\commerce\money\payment\transaction\TransactionEntityFactory::getInstance_0()->getTransactionEntityInstance_0()->createTable_0());
            $stringBuffer->append_1(\org\allbinary\data\tables\user\commerce\money\payment\transaction\TransactionResultEntityFactory::getInstance_0()->getTransactionResultEntityInstance_0()->createTable_0());
            $stringBuffer->append_1(\org\allbinary\data\tables\user\commerce\money\payment\gateway\PaymentGatewayEntityFactory::getInstance_0()->createTable_0());
            $stringBuffer->append_1(\org\allbinary\data\tables\user\commerce\inventory\item\InventoryEntityFactory::getInstance_0()->getInventoryEntityInstance_0()->createTable_0());
            $stringBuffer->append_1((new \org\allbinary\business\init\InitInfoEntity())->jinit_InitInfoEntity_0()->createTable_0());
            $stringBuffer->append_1(\org\allbinary\data\tables\log\LogTableEntityFactory::getInstance_0()->getLogTableEntityInstance_0()->createTable_0());
            $stringBuffer->append_1(\org\allbinary\data\tables\staticpages\StaticPagesEntityFactory::getInstance_0()->getStaticPagesEntityInstance_0()->createTable_0());
            $stringBuffer->append_1(\org\allbinary\data\tables\transform\info\TransformInfoEntityBuilder::getInstance_0()->createTable_0());
            $this->logUtil->putF_3((\JR::str($this->ADD_TABLES_RESULTS_LABEL) . \JR::s($stringBuffer->toString_0())), $this, $this->METHOD_ADD_TABLES);
            return true;
        } catch (\Throwable $jxN79327) {
            $jcN79327 = \JR::caught($jxN79327);
            if (($jcN79327 is \java\lang\Exception)) {
                $e = $jcN79327;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->METHOD_ADD_TABLES, $e);
            return false;
            } else {
                throw $jxN79327;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InitDbCrypted(): void {
    \org\allbinary\business\installer\InitDbCrypted::jclinit();
}

