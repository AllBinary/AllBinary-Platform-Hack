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
        } catch (\Throwable $jxN71304) {
            $jcN71304 = \JR::caught($jxN71304);
            if (($jcN71304 is \java\lang\Exception)) {
                $e = $jcN71304;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PAYMENTERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71304;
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
        } catch (\Throwable $jxN71708) {
            $jcN71708 = \JR::caught($jxN71708);
            if (($jcN71708 is \java\lang\Exception)) {
                $e = $jcN71708;
            $error = 'Failed to add';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'add()', $e);
            }
            return ((((\JR::s($error) . '<br>') . 'Exception: ') . \JR::str($e)) . '<br>');
            } else {
                throw $jxN71708;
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
        } catch (\Throwable $jxN72283) {
            $jcN72283 = \JR::caught($jxN72283);
            if (($jcN72283 is \java\lang\Exception)) {
                $e = $jcN72283;
            $error = 'Failed to update payment gateway information';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return ((((\JR::s($error) . '<br/>') . 'Exception: ') . \JR::str($e)) . '<br/>');
            } else {
                throw $jxN72283;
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
        } catch (\Throwable $jxN73155) {
            $jcN73155 = \JR::caught($jxN73155);
            if (($jcN73155 is \java\lang\Exception)) {
                $e = $jcN73155;
            $error = 'Failed to remove payment gateway from table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'remove()', $e);
            }
            return ((((\JR::s($error) . '<br/>') . 'Exception: ') . \JR::str($e)) . '<br>');
            } else {
                throw $jxN73155;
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
        } catch (\Throwable $jxN74018) {
            $jcN74018 = \JR::caught($jxN74018);
            if (($jcN74018 is \java\lang\Exception)) {
                $e = $jcN74018;
            $error = 'Failed to drop payment transaction result table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN74018;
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
        } catch (\Throwable $jxN74452) {
            $jcN74452 = \JR::caught($jxN74452);
            if (($jcN74452 is \java\lang\Exception)) {
                $e = $jcN74452;
            $error = 'Failed to create payment transaction result table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN74452;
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
        } catch (\Throwable $jxN74856) {
            $jcN74856 = \JR::caught($jxN74856);
            if (($jcN74856 is \java\lang\Exception)) {
                $e = $jcN74856;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN74856;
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
        } catch (\Throwable $jxN75335) {
            $jcN75335 = \JR::caught($jxN75335);
            if (($jcN75335 is \java\lang\Exception)) {
                $e = $jcN75335;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN75335;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentGatewayHelper(): void {
    \admin\taghelpers\PaymentGatewayHelper::jclinit();
}

