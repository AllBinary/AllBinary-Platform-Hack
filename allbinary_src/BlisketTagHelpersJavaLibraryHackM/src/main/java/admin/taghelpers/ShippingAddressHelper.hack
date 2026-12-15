// Generated Code Do Not Modify
namespace admin\taghelpers;

class ShippingAddressHelper extends \admin\taghelpers\BasicTable {
    public dynamic $logUtil = null;
    public dynamic $stringUtil = null;
    public dynamic $weblisketSession = null;
    public dynamic $request = null;
    public dynamic $userName = null;
    public dynamic $streetAddress = null;
    public dynamic $portion = null;
    public static bool $jci_ShippingAddressHelper = false;

    public static function jclinit(): void {
        if (self::$jci_ShippingAddressHelper) {
            return;
        }
        self::$jci_ShippingAddressHelper = true;
    }

    public function initFields_ShippingAddressHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        return $this;
    }
    public function jinit_ShippingAddressHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_BasicTable_0();
        $this->initFields_ShippingAddressHelper();
        $this->request = $pageContext->getRequest_0();
        $this->weblisketSession = (new \org\allbinary\logic\communication\http\request\session\WeblisketSession())->jinit_WeblisketSession_2($hashMap, $pageContext);
        $this->portion = (new \org\allbinary\business\installer\Portion())->jinit_Portion_1($hashMap);
        $this->getAddressForm_0();
        return $this;
    }
    public function getAddressForm_0(): void {
        $this->userName = $this->request->getParameter_1(\org\allbinary\business\user\UserData::$USERNAME);
        if (($this->userName === null)) {
            $this->userName = $this->request->getParameter_1(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$REMOVABLEUSERNAME);
        }
        $this->streetAddress = (new \org\allbinary\business\user\address\StreetAddress())->jinit_StreetAddress_1($this->request);
    }
    public function drop_0(): dynamic {
        try {
            $success = (new \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntity())->jinit_ShippingAddressesEntity_1($this->stringUtil->EMPTY_STRING)->drop_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, $this->commonStrings->DROP);
            }
            return $success;
        } catch (\Throwable $jxN74076) {
            $jcN74076 = \JR::caught($jxN74076);
            if (($jcN74076 is \java\lang\Exception)) {
                $e = $jcN74076;
            $error = 'Failed to drop Admin table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN74076;
            }
        }
    }
    public function create_0(): dynamic {
        try {
            $success = (new \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntity())->jinit_ShippingAddressesEntity_1($this->stringUtil->EMPTY_STRING)->createTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'create()');
            }
            return $success;
        } catch (\Throwable $jxN74528) {
            $jcN74528 = \JR::caught($jxN74528);
            if (($jcN74528 is \java\lang\Exception)) {
                $e = $jcN74528;
            $error = 'Failed to create user table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN74528;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->restoreTable_2((new \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntity())->jinit_ShippingAddressesEntity_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING), $this->portion);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'restore()');
            }
            return $result;
        } catch (\Throwable $jxN74950) {
            $jcN74950 = \JR::caught($jxN74950);
            if (($jcN74950 is \java\lang\Exception)) {
                $e = $jcN74950;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN74950;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Backup Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->backupTable_1((new \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntity())->jinit_ShippingAddressesEntity_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $result;
        } catch (\Throwable $jxN75449) {
            $jcN75449 = \JR::caught($jxN75449);
            if (($jcN75449 is \java\lang\Exception)) {
                $e = $jcN75449;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN75449;
            }
        }
    }
    public function insert_0(): dynamic {
        try {
            $success = 'Successfully Added Shipping Address';
            \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntityFactory::getInstance_0()->getInstance_1($this->weblisketSession->getUserName_0())->add_1($this->streetAddress);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'insert');
            }
            return $success;
        } catch (\Throwable $jxN75940) {
            $jcN75940 = \JR::caught($jxN75940);
            if (($jcN75940 is \java\lang\Exception)) {
                $e = $jcN75940;
            $error = 'Failed to add Shipping streetAddress';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'insert', $e);
            }
            return $error;
            } else {
                throw $jxN75940;
            }
        }
    }
    public function update_0(): dynamic {
        try {
            $success = 'Successfully Updated Shipping Address';
            \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntityFactory::getInstance_0()->getInstance_1($this->weblisketSession->getUserName_0())->update_1($this->streetAddress);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3('Successfull update of a Users Shipping Address table', $this, 'update()');
            }
            return $success;
        } catch (\Throwable $jxN76396) {
            $jcN76396 = \JR::caught($jxN76396);
            if (($jcN76396 is \java\lang\Exception)) {
                $e = $jcN76396;
            $error = 'Failed update of a Users Shipping Address Table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update', $e);
            }
            return $error;
            } else {
                throw $jxN76396;
            }
        }
    }
    public function setToBillingAddress_0(): dynamic {
        try {
            $streetAddress = \org\allbinary\data\tables\user\address\billing\BillingAddressesEntityFactory::getInstance_0()->getInstance_1($this->weblisketSession->getUserName_0())->getDefault_0();
            if (($streetAddress !== null)) {
                \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntityFactory::getInstance_0()->getInstance_1($this->weblisketSession->getUserName_0())->add_1($streetAddress);
            } else {
                return 'No Billing Address';
            }
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        } catch (\Throwable $jxN76848) {
            $jcN76848 = \JR::caught($jxN76848);
            if (($jcN76848 is \java\lang\Exception)) {
                $e = $jcN76848;
            $error = 'Failed Setting Shipping address to Billing Address';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setToBillingAddress()', $e);
            }
            return $error;
            } else {
                throw $jxN76848;
            }
        }
    }
    public function delete_0(): dynamic {
        try {
            $success = 'Successfully Removed Shipping Address';
            \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntityFactory::getInstance_0()->getInstance_1($this->weblisketSession->getUserName_0())->remove_1(\JR::box('Integer', $this->streetAddress->getId_0()));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'remove()');
            }
            return $success;
        } catch (\Throwable $jxN77306) {
            $jcN77306 = \JR::caught($jxN77306);
            if (($jcN77306 is \java\lang\Exception)) {
                $e = $jcN77306;
            $error = 'Failed to remove Shipping Address';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'remove()', $e);
            }
            return $error;
            } else {
                throw $jxN77306;
            }
        }
    }
    public function set_0(): dynamic {
        try {
            $success = 'Successfully Set Shipping Address';
            \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntityFactory::getInstance_0()->getInstance_1($this->weblisketSession->getUserName_0())->setDefault_1($this->streetAddress->getId_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'set()');
            }
            return $success;
        } catch (\Throwable $jxN77785) {
            $jcN77785 = \JR::caught($jxN77785);
            if (($jcN77785 is \java\lang\Exception)) {
                $e = $jcN77785;
            $error = 'Failed to set Shipping Address';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'set()', $e);
            }
            return $error;
            } else {
                throw $jxN77785;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ShippingAddressHelper(): void {
    \admin\taghelpers\ShippingAddressHelper::jclinit();
}

