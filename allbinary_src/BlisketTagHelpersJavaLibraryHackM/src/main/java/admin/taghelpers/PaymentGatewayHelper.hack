// Generated Code Do Not Modify
namespace admin\taghelpers;

class PaymentGatewayHelper extends \admin\taghelpers\BasicTable {
    public dynamic $logUtil = null;
    public dynamic $weblisketSession = null;
    public dynamic $httpServletRequest = null;
    public dynamic $portion = null;
    public static bool $jci_PaymentGatewayHelper = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentGatewayHelper) {
            return;
        }
        self::$jci_PaymentGatewayHelper = true;
    }

    public function initFields_PaymentGatewayHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PaymentGatewayHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_BasicTable_0();
        $this->initFields_PaymentGatewayHelper();
        try {
            $this->weblisketSession = (new \org\allbinary\logic\communication\http\request\session\WeblisketSession())->jinit_WeblisketSession_2($hashMap, $pageContext);
            $this->httpServletRequest = $pageContext->getRequest_0();
            $this->portion = (new \org\allbinary\business\installer\Portion())->jinit_Portion_1($hashMap);
        } catch (\Throwable $jxN71351) {
            $jcN71351 = \JR::caught($jxN71351);
            if (($jcN71351 is \java\lang\Exception)) {
                $e = $jcN71351;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PAYMENTERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71351;
            }
        }
        return $this;
    }
    public function insert_0(): dynamic {
        try {
            $paymentGatewayInterface = (new \org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayInterfaceFactory())->jinit_PaymentGatewayInterfaceFactory_0()->getInstance_1($this->httpServletRequest);
            $paymentGatewayInterface->setStoreName_1($this->weblisketSession->getStoreName_0());
            \org\allbinary\data\tables\user\commerce\money\payment\gateway\PaymentGatewayEntityFactory::getInstance_0()->add_1($paymentGatewayInterface);
            $success = 'Successfully Added New Payment Gateway';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'insert()');
            }
            return (\JR::s($success) . '<br/>');
        } catch (\Throwable $jxN71755) {
            $jcN71755 = \JR::caught($jxN71755);
            if (($jcN71755 is \java\lang\Exception)) {
                $e = $jcN71755;
            $error = 'Failed to add';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'add()', $e);
            }
            return ((((\JR::s($error) . '<br>') . 'Exception: ') . \JR::str($e)) . '<br>');
            } else {
                throw $jxN71755;
            }
        }
    }
    public function update_0(): dynamic {
        try {
            $paymentGatewayInterface = (new \org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayInterfaceFactory())->jinit_PaymentGatewayInterfaceFactory_0()->getInstance_1($this->httpServletRequest);
            $paymentGatewayInterface->setStoreName_1($this->weblisketSession->getStoreName_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('Gateway Name: ');
                $stringBuffer->append_1($paymentGatewayInterface->getName_0());
                $stringBuffer->append_1(' HashMap=');
                $stringBuffer->append_1(\JV::toString_0($paymentGatewayInterface->toHashMap_1(true)));
                $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'update()');
            }
            \org\allbinary\data\tables\user\commerce\money\payment\gateway\PaymentGatewayEntityFactory::getInstance_0()->update_1($paymentGatewayInterface);
            $success = 'Successfully Updated Payment Gateway information';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'update()');
            }
            return (\JR::s($success) . '<br/>');
        } catch (\Throwable $jxN72330) {
            $jcN72330 = \JR::caught($jxN72330);
            if (($jcN72330 is \java\lang\Exception)) {
                $e = $jcN72330;
            $error = 'Failed to update payment gateway information';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return ((((\JR::s($error) . '<br/>') . 'Exception: ') . \JR::str($e)) . '<br/>');
            } else {
                throw $jxN72330;
            }
        }
    }
    public function delete_0(): dynamic {
        try {
            $paymentGatewayInterface = (new \org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayInterfaceFactory())->jinit_PaymentGatewayInterfaceFactory_0()->getInstance_1($this->httpServletRequest);
            $paymentGatewayInterface->setStoreName_1($this->weblisketSession->getStoreName_0());
            $storeName = $paymentGatewayInterface->getStoreName_0();
            $gatewayName = $paymentGatewayInterface->getName_0();
            \org\allbinary\data\tables\user\commerce\money\payment\gateway\PaymentGatewayEntityFactory::getInstance_0()->remove_2($storeName, \org\allbinary\business\user\commerce\money\payment\types\BasicPaymentTypeUtil::getInstance_0()->get_1($gatewayName));
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1('Successfully Removed payment gateway where store name=');
            $stringBuffer->append_1($storeName);
            $stringBuffer->append_1(' and gateway name=');
            $stringBuffer->append_1($gatewayName);
            $success = $stringBuffer->toString_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'delete()');
            }
            return (\JR::s($success) . '<br/>');
        } catch (\Throwable $jxN73202) {
            $jcN73202 = \JR::caught($jxN73202);
            if (($jcN73202 is \java\lang\Exception)) {
                $e = $jcN73202;
            $error = 'Failed to remove payment gateway from table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'remove()', $e);
            }
            return ((((\JR::s($error) . '<br/>') . 'Exception: ') . \JR::str($e)) . '<br>');
            } else {
                throw $jxN73202;
            }
        }
    }
    public function drop_0(): dynamic {
        try {
            $success = \org\allbinary\data\tables\user\commerce\money\payment\gateway\PaymentGatewayEntityFactory::getInstance_0()->dropTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, $this->commonStrings->DROP);
            }
            return $success;
        } catch (\Throwable $jxN74065) {
            $jcN74065 = \JR::caught($jxN74065);
            if (($jcN74065 is \java\lang\Exception)) {
                $e = $jcN74065;
            $error = 'Failed to drop payment transaction result table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN74065;
            }
        }
    }
    public function create_0(): dynamic {
        try {
            $success = \org\allbinary\data\tables\user\commerce\money\payment\gateway\PaymentGatewayEntityFactory::getInstance_0()->createTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'create()');
            }
            return $success;
        } catch (\Throwable $jxN74499) {
            $jcN74499 = \JR::caught($jxN74499);
            if (($jcN74499 is \java\lang\Exception)) {
                $e = $jcN74499;
            $error = 'Failed to create payment transaction result table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN74499;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->restoreTable_2(\org\allbinary\data\tables\user\commerce\money\payment\gateway\PaymentGatewayEntityFactory::getInstance_0(), $this->portion);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'restore()');
            }
            return $result;
        } catch (\Throwable $jxN74903) {
            $jcN74903 = \JR::caught($jxN74903);
            if (($jcN74903 is \java\lang\Exception)) {
                $e = $jcN74903;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN74903;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->backupTable_1(\org\allbinary\data\tables\user\commerce\money\payment\gateway\PaymentGatewayEntityFactory::getInstance_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $result;
        } catch (\Throwable $jxN75382) {
            $jcN75382 = \JR::caught($jxN75382);
            if (($jcN75382 is \java\lang\Exception)) {
                $e = $jcN75382;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN75382;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentGatewayHelper(): void {
    \admin\taghelpers\PaymentGatewayHelper::jclinit();
}

