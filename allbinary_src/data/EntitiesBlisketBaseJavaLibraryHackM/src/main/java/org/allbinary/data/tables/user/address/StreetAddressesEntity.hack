// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\address;

class StreetAddressesEntity extends \org\allbinary\logic\communication\sql\AbSqlBean implements \org\allbinary\data\tables\user\address\StreetAddressesEntityInterface {
    public dynamic $logUtil = null;
    public dynamic $userName = null;
    public static bool $jci_StreetAddressesEntity = false;

    public static function jclinit(): void {
        if (self::$jci_StreetAddressesEntity) {
            return;
        }
        self::$jci_StreetAddressesEntity = true;
    }

    public function initFields_StreetAddressesEntity(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_StreetAddressesEntity_0(): this {
        $this->jinit_AbSqlBean_1((new \org\allbinary\business\init\db\UserDbInitInfo())->jinit_UserDbInitInfo_0());
        $this->initFields_StreetAddressesEntity();
        return $this;
    }
    public function jinit_StreetAddressesEntity_1(dynamic $userName): this {
        $this->jinit_AbSqlBean_1((new \org\allbinary\business\init\db\UserDbInitInfo())->jinit_UserDbInitInfo_0());
        $this->initFields_StreetAddressesEntity();
        $this->userName = $userName;
        return $this;
    }
    public function remove_1(dynamic $index): void {
        try {
            $whereHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $whereHashMap->put_2(\org\allbinary\business\user\UserData::$USERNAME, $this->userName);
            $whereHashMap->put_2(\org\allbinary\business\user\address\StreetAddressData::$ID, \JN::toString_0($index));
            parent::deleteWhere_1($whereHashMap);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, 'remove');
            }
        } catch (\Throwable $jxN74509) {
            $jcN74509 = \JR::caught($jxN74509);
            if (($jcN74509 is \java\lang\Exception)) {
                $e = $jcN74509;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'remove', $e);
            }
            } else {
                throw $jxN74509;
            }
        }
    }
    public function add_1(dynamic $address): void {
        $this->add_2($address, \org\allbinary\data\tables\TableDataFactory::getInstance_0()->INTEGER_MAX_VALUE_STRING);
    }
    public function add_2(dynamic $address, dynamic $index): void {
        try {
            $values = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $values->add_1($index);
            $values->add_1($this->userName);
            $values->add_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
            $values->add_1($address->getName_0());
            $values->add_1($address->getStreet_0());
            $values->add_1($address->getCity_0());
            $values->add_1($address->getState_0());
            $values->add_1($address->getCode_0());
            $values->add_1($address->getCountry_0());
            $calendar = \java\util\Calendar::getInstance_0();
            $time = \JR::newString(\JN::toString_0(\JR::box('Long', $calendar->getTimeInMillis_0())));
            $values->add_1($time);
            parent::insert_1($values);
            $this->setDefault_1($this->getLastId_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, 'add');
            }
        } catch (\Throwable $jxN75123) {
            $jcN75123 = \JR::caught($jxN75123);
            if (($jcN75123 is \java\lang\Exception)) {
                $e = $jcN75123;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'add', $e);
            }
            } else {
                throw $jxN75123;
            }
        }
    }
    public function update_1(dynamic $address): void {
        try {
            $addressHashMap = $address->toHashMap_0();
            $whereKeyValuePairs = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $whereKeyValuePairs->put_2(\org\allbinary\business\user\address\StreetAddressData::$ID, $address->getId_0());
            $whereKeyValuePairs->put_2(\org\allbinary\business\user\UserData::$USERNAME, $this->userName);
            parent::updateWhere_2($whereKeyValuePairs, $addressHashMap);
            $this->setDefault_1($address->getId_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, 'update');
            }
        } catch (\Throwable $jxN76056) {
            $jcN76056 = \JR::caught($jxN76056);
            if (($jcN76056 is \java\lang\Exception)) {
                $e = $jcN76056;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'add', $e);
            }
            } else {
                throw $jxN76056;
            }
        }
    }
    public function getLastId_0(): dynamic {
        return parent::getLargestIntegerInColumnWhere_3(\org\allbinary\business\user\address\StreetAddressData::$ID, \org\allbinary\business\user\UserData::$USERNAME, $this->userName);
    }
    public function get_0(): dynamic {
        try {
            $streetAddressVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $keyAndValue = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $keyAndValue->put_2(\org\allbinary\business\user\UserData::$USERNAME, $this->userName);
            $addressList = parent::getRows_1($keyAndValue);
            $size = $addressList->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $addressHashMap = $addressList->get_1($index);
                $streetAddress = (new \org\allbinary\business\user\address\StreetAddress())->jinit_StreetAddress_1($addressHashMap);
                if (($streetAddress !== null)) {
                    $streetAddressVector->add_1($streetAddress);
                }
            }
            return $streetAddressVector;
        } catch (\Throwable $jxN76740) {
            $jcN76740 = \JR::caught($jxN76740);
            if (($jcN76740 is \java\lang\Exception)) {
                $e = $jcN76740;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->commonStrings->GET, $e);
            }
            return null;
            } else {
                throw $jxN76740;
            }
        }
    }
    public function get_1(dynamic $index): dynamic {
        try {
            $keyAndValue = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $keyAndValue->put_2(\org\allbinary\business\user\UserData::$USERNAME, $this->userName);
            $keyAndValue->put_2(\org\allbinary\business\user\address\StreetAddressData::$ID, \JN::toString_0($index));
            $addressHashMap = parent::getRow_1($keyAndValue);
            if (($addressHashMap !== null)) {
                return (new \org\allbinary\business\user\address\StreetAddress())->jinit_StreetAddress_1($addressHashMap);
            } else {
                return null;
            }
        } catch (\Throwable $jxN77456) {
            $jcN77456 = \JR::caught($jxN77456);
            if (($jcN77456 is \java\lang\Exception)) {
                $e = $jcN77456;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->commonStrings->GET, $e);
            }
            return null;
            } else {
                throw $jxN77456;
            }
        }
    }
    public function getDefault_0(): dynamic {
        try {
            $addressHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $updateKeyAndValue = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $updateKeyAndValue->put_2(\org\allbinary\business\user\address\StreetAddressData::$DEFAULT, \org\allbinary\business\user\address\StreetAddressData::$DEFAULT);
            $updateKeyAndValue->put_2(\org\allbinary\business\user\UserData::$USERNAME, $this->userName);
            $addressHashMap = parent::getRow_1($updateKeyAndValue);
            if (($addressHashMap !== null)) {
                $streetAddress = (new \org\allbinary\business\user\address\StreetAddress())->jinit_StreetAddress_1($addressHashMap);
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                    $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, 'getDefault');
                }
                return $streetAddress;
            } else {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                    $this->logUtil->putF_3('No Default Address Found', $this, 'getDefault');
                }
                return null;
            }
        } catch (\Throwable $jxN77970) {
            $jcN77970 = \JR::caught($jxN77970);
            if (($jcN77970 is \java\lang\Exception)) {
                $e = $jcN77970;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'getDefault', $e);
            }
            return null;
            } else {
                throw $jxN77970;
            }
        }
    }
    public function setDefault_1(dynamic $value): void {
        try {
            $updateKeyAndValue = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $whereKeyAndValue = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $whereKeyAndValue->put_2(\org\allbinary\business\user\UserData::$USERNAME, $this->userName);
            $streetAddress = $this->getDefault_0();
            if (($streetAddress !== null)) {
                $updateKeyAndValue->put_2(\org\allbinary\business\user\address\StreetAddressData::$DEFAULT, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
                $whereKeyAndValue->put_2(\org\allbinary\business\user\address\StreetAddressData::$ID, $streetAddress->getId_0());
                parent::updateWhere_2($whereKeyAndValue, $updateKeyAndValue);
            }
            $whereKeyAndValue->put_2(\org\allbinary\business\user\address\StreetAddressData::$ID, $value);
            $updateKeyAndValue->put_2(\org\allbinary\business\user\address\StreetAddressData::$DEFAULT, \org\allbinary\business\user\address\StreetAddressData::$DEFAULT);
            parent::updateWhere_2($whereKeyAndValue, $updateKeyAndValue);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, 'setDefault');
            }
        } catch (\Throwable $jxN78734) {
            $jcN78734 = \JR::caught($jxN78734);
            if (($jcN78734 is \java\lang\Exception)) {
                $e = $jcN78734;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'setShippingAddress', $e);
            }
            } else {
                throw $jxN78734;
            }
        }
    }
    public function getUserName_0(): dynamic {
        return $this->userName;
    }
    public function createTableStatement_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->CREATE_TABLE)->append_1($this->getTableName_0())->append_1($this->sqlStrings->START)->append_1(\org\allbinary\business\user\address\StreetAddressData::$ID)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)->append_1(\org\allbinary\business\user\UserData::$USERNAME)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1(\org\allbinary\business\user\address\StreetAddressData::$DEFAULT)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1(\org\allbinary\business\user\address\StreetAddressData::$NAME)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1(\org\allbinary\business\user\address\StreetAddressData::$STREET)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN)->append_1(\org\allbinary\business\user\address\StreetAddressData::$CITY)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN)->append_1(\org\allbinary\business\user\address\StreetAddressData::$STATE)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN)->append_1(\org\allbinary\business\user\address\StreetAddressData::$CODE)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN)->append_1(\org\allbinary\business\user\address\StreetAddressData::$COUNTRY)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN)->append_1(\org\allbinary\business\entry\EntryData::getInstance_0()->TIMECREATED)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1($this->sqlStrings->PRIMARY_KEY)->append_1(\org\allbinary\business\user\address\StreetAddressData::$ID)->append_1($this->sqlStrings->END);
        return $stringBuffer->toString_0();
    }
    public function createTable_0(): dynamic {
        return parent::createTable_1($this->createTableStatement_0());
    }
    public function drop_0(): dynamic {
        return parent::dropTable_0();
    }
    public function dropTable_0(): dynamic {
        return parent::dropTable_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_StreetAddressesEntity(): void {
    \org\allbinary\data\tables\user\address\StreetAddressesEntity::jclinit();
}

