// Generated Code Do Not Modify
namespace admin\taghelpers;

class BillingAddressHelper extends \admin\taghelpers\Table {
    public dynamic $logUtil = null;
    public dynamic $stringUtil = null;
    public dynamic $weblisketSession = null;
    public dynamic $request = null;
    public dynamic $userName = null;
    public dynamic $streetAddress = null;
    public dynamic $portion = null;
    public static bool $jci_BillingAddressHelper = false;

    public static function jclinit(): void {
        if (self::$jci_BillingAddressHelper) {
            return;
        }
        self::$jci_BillingAddressHelper = true;
    }

    public function initFields_BillingAddressHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        return $this;
    }
    public function jinit_BillingAddressHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_Table_0();
        $this->initFields_BillingAddressHelper();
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
            $success = (new \org\allbinary\data\tables\user\address\billing\BillingAddressesEntity())->jinit_BillingAddressesEntity_1($this->stringUtil->EMPTY_STRING)->drop_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, $this->commonStrings->DROP);
            }
            return $success;
        } catch (\Throwable $jxN91701) {
            $jcN91701 = \JR::caught($jxN91701);
            if (($jcN91701 is \java\lang\Exception)) {
                $e = $jcN91701;
            $error = 'Failed to drop Admin table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN91701;
            }
        }
    }
    public function create_0(): dynamic {
        try {
            $success = (new \org\allbinary\data\tables\user\address\billing\BillingAddressesEntity())->jinit_BillingAddressesEntity_1($this->stringUtil->EMPTY_STRING)->createTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'create()');
            }
            return $success;
        } catch (\Throwable $jxN92153) {
            $jcN92153 = \JR::caught($jxN92153);
            if (($jcN92153 is \java\lang\Exception)) {
                $e = $jcN92153;
            $error = 'Failed to create user table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN92153;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $billingAddressesEntity = (new \org\allbinary\data\tables\user\address\billing\BillingAddressesEntity())->jinit_BillingAddressesEntity_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->restoreTable_2($billingAddressesEntity, $this->portion);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'restore()');
            }
            return $result;
        } catch (\Throwable $jxN92575) {
            $jcN92575 = \JR::caught($jxN92575);
            if (($jcN92575 is \java\lang\Exception)) {
                $e = $jcN92575;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN92575;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Backup Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->backupTable_1((new \org\allbinary\data\tables\user\address\billing\BillingAddressesEntity())->jinit_BillingAddressesEntity_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $result;
        } catch (\Throwable $jxN93119) {
            $jcN93119 = \JR::caught($jxN93119);
            if (($jcN93119 is \java\lang\Exception)) {
                $e = $jcN93119;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN93119;
            }
        }
    }
    public function insert_0(): dynamic {
        try {
            $success = 'Successfully Added Billing Address';
            \org\allbinary\data\tables\user\address\billing\BillingAddressesEntityFactory::getInstance_0()->getInstance_1($this->weblisketSession->getUserName_0())->add_1($this->streetAddress);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'add()');
            }
            return $success;
        } catch (\Throwable $jxN93610) {
            $jcN93610 = \JR::caught($jxN93610);
            if (($jcN93610 is \java\lang\Exception)) {
                $e = $jcN93610;
            $error = 'Failed to add Billing Address';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'add()', $e);
            }
            return $error;
            } else {
                throw $jxN93610;
            }
        }
    }
    public function update_0(): dynamic {
        try {
            $success = 'Successfully Updated Billing Address';
            \org\allbinary\data\tables\user\address\billing\BillingAddressesEntityFactory::getInstance_0()->getInstance_1($this->weblisketSession->getUserName_0())->update_1($this->streetAddress);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3('Successfull update of a user Billing Address table', $this, 'update()');
            }
            return $success;
        } catch (\Throwable $jxN94066) {
            $jcN94066 = \JR::caught($jxN94066);
            if (($jcN94066 is \java\lang\Exception)) {
                $e = $jcN94066;
            $error = 'Failed update of a User Billing Address Table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return $error;
            } else {
                throw $jxN94066;
            }
        }
    }
    public function setToShippingAddress_0(): dynamic {
        try {
            $shippingAddressesEntityFactory = \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntityFactory::getInstance_0();
            $streetAddress = $shippingAddressesEntityFactory->getInstance_1($this->weblisketSession->getUserName_0())->getDefault_0();
            if (($streetAddress !== null)) {
                $shippingAddressesEntityFactory->getInstance_1($this->weblisketSession->getUserName_0())->add_1($streetAddress);
            } else {
                return 'No Shipping Address';
            }
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        } catch (\Throwable $jxN94518) {
            $jcN94518 = \JR::caught($jxN94518);
            if (($jcN94518 is \java\lang\Exception)) {
                $e = $jcN94518;
            $error = 'Failed to Set Billing address to Shipping Address';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setToShippingAddress()', $e);
            }
            return $error;
            } else {
                throw $jxN94518;
            }
        }
    }
    public function delete_0(): dynamic {
        try {
            $success = 'Successfully Removed Billing Address';
            \org\allbinary\data\tables\user\address\billing\BillingAddressesEntityFactory::getInstance_0()->getInstance_1($this->weblisketSession->getUserName_0())->remove_1(\JR::box('Integer', $this->streetAddress->getId_0()));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'delete()');
            }
            return $success;
        } catch (\Throwable $jxN95003) {
            $jcN95003 = \JR::caught($jxN95003);
            if (($jcN95003 is \java\lang\Exception)) {
                $e = $jcN95003;
            $error = 'Failed to remove Billing Address';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'delete()', $e);
            }
            return $error;
            } else {
                throw $jxN95003;
            }
        }
    }
    public function set_0(): dynamic {
        try {
            $success = 'Successfully Set Billing Address';
            \org\allbinary\data\tables\user\address\billing\BillingAddressesEntityFactory::getInstance_0()->getInstance_1($this->weblisketSession->getUserName_0())->setDefault_1($this->streetAddress->getId_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'set()');
            }
            return $success;
        } catch (\Throwable $jxN95482) {
            $jcN95482 = \JR::caught($jxN95482);
            if (($jcN95482 is \java\lang\Exception)) {
                $e = $jcN95482;
            $error = 'Failed to set billing Address';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'set()', $e);
            }
            return $error;
            } else {
                throw $jxN95482;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BillingAddressHelper(): void {
    \admin\taghelpers\BillingAddressHelper::jclinit();
}

