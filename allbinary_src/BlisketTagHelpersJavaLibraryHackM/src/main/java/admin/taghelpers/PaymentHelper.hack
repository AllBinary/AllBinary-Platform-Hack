// Generated Code Do Not Modify
namespace admin\taghelpers;

class PaymentHelper extends \admin\taghelpers\Table {
    public dynamic $logUtil = null;
    public dynamic $weblisketSession = null;
    public dynamic $request = null;
    public dynamic $value = null;
    public dynamic $portion = null;
    public static bool $jci_PaymentHelper = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentHelper) {
            return;
        }
        self::$jci_PaymentHelper = true;
    }

    public function initFields_PaymentHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PaymentHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_Table_0();
        $this->initFields_PaymentHelper();
        $this->request = $pageContext->getRequest_0();
        $this->weblisketSession = (new \org\allbinary\logic\communication\http\request\session\WeblisketSession())->jinit_WeblisketSession_2($hashMap, $pageContext);
        $this->portion = (new \org\allbinary\business\installer\Portion())->jinit_Portion_1($hashMap);
        $this->getFormData_0();
        return $this;
    }
    public function getFormData_0(): void {
        $this->value = $this->request->getParameter_1('VALUE');
    }
    public function insert_0(): dynamic {
        try {
            $success = 'Successfully Added Payment';
            $paymentEntity = \org\allbinary\data\tables\user\commerce\money\payment\PaymentEntityFactory::getInstance_0()->getPaymentEntityInstance_0();
            $paymentInterface = \org\allbinary\business\user\commerce\money\payment\PaymentFactory::getInstance_1($this->request);
            $paymentEntity->add_2($this->weblisketSession->getUserName_0(), $paymentInterface);
            $paymentEntity->setDefault_2($this->weblisketSession->getUserName_0(), \JR::box('Integer', $paymentEntity->getLastId_1($this->weblisketSession->getUserName_0())));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'addPayment()');
            }
            return $success;
        } catch (\Throwable $jxN90712) {
            $jcN90712 = \JR::caught($jxN90712);
            if (($jcN90712 is \java\lang\Exception)) {
                $e = $jcN90712;
            $error = 'Failed to add Payment';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'addPayment()', $e);
            }
            return $error;
            } else {
                throw $jxN90712;
            }
        }
    }
    public function select_0(): dynamic {
        try {
            $success = 'Successfully Selected Payment';
            $paymentEntity = \org\allbinary\data\tables\user\commerce\money\payment\PaymentEntityFactory::getInstance_0()->getPaymentEntityInstance_0();
            $paymentEntity->setDefault_2($this->weblisketSession->getUserName_0(), \JR::box('Integer', $this->value));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'selectPayment()');
            }
            return $success;
        } catch (\Throwable $jxN91349) {
            $jcN91349 = \JR::caught($jxN91349);
            if (($jcN91349 is \java\lang\Exception)) {
                $e = $jcN91349;
            $error = 'Failed to select Payment';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'selectPayment()', $e);
            }
            return $error;
            } else {
                throw $jxN91349;
            }
        }
    }
    public function delete_0(): dynamic {
        try {
            $success = 'Successfully Removed Payment';
            $paymentEntity = \org\allbinary\data\tables\user\commerce\money\payment\PaymentEntityFactory::getInstance_0()->getPaymentEntityInstance_0();
            $paymentEntity->remove_2($this->weblisketSession->getUserName_0(), \JR::box('Integer', $this->value));
            $paymentInterface = $paymentEntity->getDefault_1($this->weblisketSession->getUserName_0());
            if (($paymentInterface === null)) {
                $paymentEntity->setDefault_2($this->weblisketSession->getUserName_0(), \JR::box('Integer', $paymentEntity->getLastId_1($this->weblisketSession->getUserName_0())));
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'removePayment()');
            }
            return $success;
        } catch (\Throwable $jxN91852) {
            $jcN91852 = \JR::caught($jxN91852);
            if (($jcN91852 is \java\lang\Exception)) {
                $e = $jcN91852;
            $error = 'Failed to remove Payment';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'removePayment()', $e);
            }
            return $error;
            } else {
                throw $jxN91852;
            }
        }
    }
    public function drop_0(): dynamic {
        try {
            $paymentEntity = \org\allbinary\data\tables\user\commerce\money\payment\PaymentEntityFactory::getInstance_0()->getPaymentEntityInstance_0();
            $success = $paymentEntity->dropTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, $this->commonStrings->DROP);
            }
            return $success;
        } catch (\Throwable $jxN92542) {
            $jcN92542 = \JR::caught($jxN92542);
            if (($jcN92542 is \java\lang\Exception)) {
                $e = $jcN92542;
            $error = 'Failed to drop Admin table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN92542;
            }
        }
    }
    public function create_0(): dynamic {
        try {
            $paymentEntity = \org\allbinary\data\tables\user\commerce\money\payment\PaymentEntityFactory::getInstance_0()->getPaymentEntityInstance_0();
            $success = $paymentEntity->createTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'create()');
            }
            return $success;
        } catch (\Throwable $jxN93019) {
            $jcN93019 = \JR::caught($jxN93019);
            if (($jcN93019 is \java\lang\Exception)) {
                $e = $jcN93019;
            $error = 'Failed to create user table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN93019;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->restoreTable_2(\org\allbinary\data\tables\user\commerce\money\payment\PaymentEntityFactory::getInstance_0()->getPaymentEntityInstance_0(), $this->portion);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'restore()');
            }
            return $result;
        } catch (\Throwable $jxN93466) {
            $jcN93466 = \JR::caught($jxN93466);
            if (($jcN93466 is \java\lang\Exception)) {
                $e = $jcN93466;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN93466;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Backup Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->backupTable_1(\org\allbinary\data\tables\user\commerce\money\payment\PaymentEntityFactory::getInstance_0()->getPaymentEntityInstance_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $result;
        } catch (\Throwable $jxN93950) {
            $jcN93950 = \JR::caught($jxN93950);
            if (($jcN93950 is \java\lang\Exception)) {
                $e = $jcN93950;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN93950;
            }
        }
    }
    public function update_0(): dynamic {
        return $this->commonStrings->NOT_IMPLEMENTED;
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentHelper(): void {
    \admin\taghelpers\PaymentHelper::jclinit();
}

