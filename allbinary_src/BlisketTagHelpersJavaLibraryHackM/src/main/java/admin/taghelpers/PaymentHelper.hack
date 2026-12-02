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
        } catch (\Throwable $jxN89696) {
            $jcN89696 = \JR::caught($jxN89696);
            if (($jcN89696 is \java\lang\Exception)) {
                $e = $jcN89696;
            $error = 'Failed to add Payment';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'addPayment()', $e);
            }
            return $error;
            } else {
                throw $jxN89696;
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
        } catch (\Throwable $jxN90333) {
            $jcN90333 = \JR::caught($jxN90333);
            if (($jcN90333 is \java\lang\Exception)) {
                $e = $jcN90333;
            $error = 'Failed to select Payment';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'selectPayment()', $e);
            }
            return $error;
            } else {
                throw $jxN90333;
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
        } catch (\Throwable $jxN90836) {
            $jcN90836 = \JR::caught($jxN90836);
            if (($jcN90836 is \java\lang\Exception)) {
                $e = $jcN90836;
            $error = 'Failed to remove Payment';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'removePayment()', $e);
            }
            return $error;
            } else {
                throw $jxN90836;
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
        } catch (\Throwable $jxN91526) {
            $jcN91526 = \JR::caught($jxN91526);
            if (($jcN91526 is \java\lang\Exception)) {
                $e = $jcN91526;
            $error = 'Failed to drop Admin table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN91526;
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
        } catch (\Throwable $jxN92003) {
            $jcN92003 = \JR::caught($jxN92003);
            if (($jcN92003 is \java\lang\Exception)) {
                $e = $jcN92003;
            $error = 'Failed to create user table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN92003;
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
        } catch (\Throwable $jxN92450) {
            $jcN92450 = \JR::caught($jxN92450);
            if (($jcN92450 is \java\lang\Exception)) {
                $e = $jcN92450;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN92450;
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
        } catch (\Throwable $jxN92934) {
            $jcN92934 = \JR::caught($jxN92934);
            if (($jcN92934 is \java\lang\Exception)) {
                $e = $jcN92934;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN92934;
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

