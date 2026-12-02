// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\commerce\money\payment\gateway;

class PaymentGatewayEntity extends \org\allbinary\logic\communication\sql\AbSqlBean implements \org\allbinary\data\tables\user\commerce\money\payment\gateway\PaymentGatewayEntityInterface {
    public dynamic $logUtil = null;
    public dynamic $tableName = null;
    public static bool $jci_PaymentGatewayEntity = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentGatewayEntity) {
            return;
        }
        self::$jci_PaymentGatewayEntity = true;
    }

    public function initFields_PaymentGatewayEntity(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->tableName = 'paymentgateways';
        return $this;
    }
    public function jinit_PaymentGatewayEntity_0(): this {
        $this->jinit_AbSqlBean_1((new \org\allbinary\business\init\db\UserDbInitInfo())->jinit_UserDbInitInfo_0());
        $this->initFields_PaymentGatewayEntity();
        $this->setTableName_1($this->tableName);
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
            $this->logUtil->putF_3($this->commonStrings->CONSTRUCTOR, $this, $this->commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function add_1(dynamic $paymentGatewayInterface): void {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, 'add');
            }
            $vector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $vector->add_1((new \org\allbinary\data\generator\PaymentGatewayIdGenerator())->jinit_PaymentGatewayIdGenerator_0()->getNext_0());
            $vector->addAllList_1((new \org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayEncryptedMapping())->jinit_PaymentGatewayEncryptedMapping_1($paymentGatewayInterface)->toVector_0());
            $calendar = \java\util\Calendar::getInstance_0();
            $time = \JR::newString(\JN::toString_0(\JR::box('Long', $calendar->getTimeInMillis_0())));
            $vector->add_1($time);
            $vector->add_1($time);
            parent::insert_1($vector);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->END, $this, 'add');
            }
        } catch (\Throwable $jxN76184) {
            $jcN76184 = \JR::caught($jxN76184);
            if (($jcN76184 is \java\lang\Exception)) {
                $e = $jcN76184;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'add', $e);
            }
            } else {
                throw $jxN76184;
            }
        }
    }
    public function update_1(dynamic $paymentGatewayInterface): void {
        try {
            $calendar = \java\util\Calendar::getInstance_0();
            $time = \JR::newString(\JN::toString_0(\JR::box('Long', $calendar->getTimeInMillis_0())));
            $paymentGatewayInterface->setLastModified_1($time);
            $whereKeyValuePairs = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $whereKeyValuePairs->put_2(\JV::toString_0(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME), $paymentGatewayInterface->getStoreName_0());
            $whereKeyValuePairs->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$NAME), $paymentGatewayInterface->getName_0());
            if (($whereKeyValuePairs->get_1(\org\allbinary\business\entry\EntryData::getInstance_0()->TIMECREATED) !== null)) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Don\'t update TimeCreated for update'));
            }
            $updateHashMap = (new \org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayEncryptedMapping())->jinit_PaymentGatewayEncryptedMapping_1($paymentGatewayInterface)->toHashMap_0();
            parent::updateWhere_2($whereKeyValuePairs, $updateHashMap);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, 'update');
            }
        } catch (\Throwable $jxN76974) {
            $jcN76974 = \JR::caught($jxN76974);
            if (($jcN76974 is \java\lang\Exception)) {
                $e = $jcN76974;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'update', $e);
            }
            } else {
                throw $jxN76974;
            }
        }
    }
    public function getPaymentGatewayInterface_2(dynamic $storeName, dynamic $paymentType): dynamic {
        try {
            $paymentGatewayHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $whereKeyAndValue = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $whereKeyAndValue->put_2(\JV::toString_0(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME), $storeName);
            $whereKeyAndValue->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$NAME), $paymentType->getName_0());
            $paymentGatewayHashMap = parent::getRow_1($whereKeyAndValue);
            if (($paymentGatewayHashMap !== null)) {
                $userName = $paymentGatewayHashMap->get_1(\JS::toString_0(\org\allbinary\business\user\UserData::$USERNAME));
                $password = $paymentGatewayHashMap->get_1(\JS::toString_0(\org\allbinary\business\user\UserData::$PASSWORD));
                $special1 = $paymentGatewayHashMap->get_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL1));
                $special2 = $paymentGatewayHashMap->get_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL2));
                $special3 = $paymentGatewayHashMap->get_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL3));
                $special4 = $paymentGatewayHashMap->get_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL4));
                $special5 = $paymentGatewayHashMap->get_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL5));
                $special6 = $paymentGatewayHashMap->get_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL6));
                $special7 = $paymentGatewayHashMap->get_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL7));
                $special8 = $paymentGatewayHashMap->get_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL8));
                $special9 = $paymentGatewayHashMap->get_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL9));
                $superCrypt = (new \org\allbinary\logic\control\crypt\SuperCrypt())->jinit_SuperCrypt_1(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$CRYPTNUM);
                $paymentGatewayHashMap->put_2(\JS::toString_0(\org\allbinary\business\user\UserData::$USERNAME), $superCrypt->decrypt_1($userName));
                $paymentGatewayHashMap->put_2(\JS::toString_0(\org\allbinary\business\user\UserData::$PASSWORD), $superCrypt->decrypt_1($password));
                $paymentGatewayHashMap->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL1), $superCrypt->decrypt_1($special1));
                $paymentGatewayHashMap->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL2), $superCrypt->decrypt_1($special2));
                $paymentGatewayHashMap->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL3), $superCrypt->decrypt_1($special3));
                $paymentGatewayHashMap->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL4), $superCrypt->decrypt_1($special4));
                $paymentGatewayHashMap->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL5), $superCrypt->decrypt_1($special5));
                $paymentGatewayHashMap->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL6), $superCrypt->decrypt_1($special6));
                $paymentGatewayHashMap->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL7), $superCrypt->decrypt_1($special7));
                $paymentGatewayHashMap->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL8), $superCrypt->decrypt_1($special8));
                $paymentGatewayHashMap->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL9), $superCrypt->decrypt_1($special9));
                $paymentGatewayInterface = (new \org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayInterfaceFactory())->jinit_PaymentGatewayInterfaceFactory_0()->getInstance_1($paymentGatewayHashMap);
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                    $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, 'getPaymentGatewayInterface()');
                }
                return $paymentGatewayInterface;
            } else {
                return (new \org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayInterfaceFactory())->jinit_PaymentGatewayInterfaceFactory_0()->getInstance_1($paymentType);
            }
        } catch (\Throwable $jxN77815) {
            $jcN77815 = \JR::caught($jxN77815);
            if (($jcN77815 is \java\lang\Exception)) {
                $e = $jcN77815;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4(('Command Failed for paymentType: ' . \JR::s($paymentType->getName_0())), $this, 'getPaymentGatewayInterface', $e);
            }
            return null;
            } else {
                throw $jxN77815;
            }
        }
    }
    public function findPaymentTypeVectorByStore_1(dynamic $storeName): dynamic {
        try {
            $paymentGatewayNameVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $paymentGatewayNameVector = parent::getColumnWhere_3(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$NAME), \JV::toString_0(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME), $storeName);
            if (($paymentGatewayNameVector !== null)) {
                $paymentGatewayVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
                $size = $paymentGatewayNameVector->size_0();
                $i = 0;
                for (; ($i < $size); $i = \JR::i32($i + 1)) {
                    $paymentTypeString = $paymentGatewayNameVector->get_1($i);
                    $paymentType = \org\allbinary\business\user\commerce\money\payment\types\BasicPaymentTypeUtil::getInstance_0()->get_1($paymentTypeString);
                    $paymentGatewayVector->add_1($paymentType);
                }
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                    $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, 'findPaymentTypeVectorByStore()');
                }
                return $paymentGatewayVector;
            } else {
                return (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            }
        } catch (\Throwable $jxN80354) {
            $jcN80354 = \JR::caught($jxN80354);
            if (($jcN80354 is \java\lang\Exception)) {
                $e = $jcN80354;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'findPaymentTypeVectorByStore', $e);
            }
            return null;
            } else {
                throw $jxN80354;
            }
        }
    }
    public function remove_2(dynamic $storeName, dynamic $paymentType): void {
        try {
            $whereHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $whereHashMap->put_2(\JV::toString_0(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME), $storeName);
            $whereHashMap->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$NAME), $paymentType->getName_0());
            parent::deleteWhere_1($whereHashMap);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, 'remove');
            }
        } catch (\Throwable $jxN81201) {
            $jcN81201 = \JR::caught($jxN81201);
            if (($jcN81201 is \java\lang\Exception)) {
                $e = $jcN81201;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'remove', $e);
            }
            } else {
                throw $jxN81201;
            }
        }
    }
    public function createTableStatement_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->CREATE_TABLE);
        $stringBuffer->append_1($this->tableName);
        $stringBuffer->append_1($this->sqlStrings->START);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$ID));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL);
        $stringBuffer->append_1(\org\allbinary\business\entry\EntryData::getInstance_0()->ENABLE);
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME);
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$NAME));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\org\allbinary\business\user\commerce\money\payment\PaymentData::$METHOD);
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$MODE));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$TESTPROTOCOL));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$TESTSERVER));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$TESTPORT));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$TESTPATH));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SERVERPROTOCOL));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SERVER));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SERVERPORT));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SERVERPATH));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\org\allbinary\business\user\UserData::$USERNAME);
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\org\allbinary\business\user\UserData::$PASSWORD);
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$TIMEOUT));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$PROXYPROTOCOL));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$PROXYSERVER));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$PROXYPORT));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$PROXYPATH));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$PROXYUSERNAME));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$PROXYPASSWORD));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$PROXYTIMEOUT));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL1));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL2));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL3));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL4));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL5));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL6));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL7));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL8));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$SPECIAL9));
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\org\allbinary\business\entry\EntryData::getInstance_0()->LASTMODIFIED);
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer->append_1(\org\allbinary\business\entry\EntryData::getInstance_0()->TIMECREATED);
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer->append_1($this->sqlStrings->PRIMARY_KEY);
        $stringBuffer->append_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$ID));
        $stringBuffer->append_1($this->sqlStrings->END);
        return $stringBuffer->toString_0();
    }
    public function createTable_0(): dynamic {
        return parent::createTable_1($this->createTableStatement_0());
    }
    public function dropTable_0(): dynamic {
        return parent::dropTable_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentGatewayEntity(): void {
    \org\allbinary\data\tables\user\commerce\money\payment\gateway\PaymentGatewayEntity::jclinit();
}

