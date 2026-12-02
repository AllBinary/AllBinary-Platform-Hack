// Generated Code Do Not Modify
namespace admin\taghelpers;

class AdminConfigurationRequestHelper extends \admin\taghelpers\ModifyTable {
    public dynamic $logUtil = null;
    public dynamic $request = null;
    public static bool $jci_AdminConfigurationRequestHelper = false;

    public static function jclinit(): void {
        if (self::$jci_AdminConfigurationRequestHelper) {
            return;
        }
        self::$jci_AdminConfigurationRequestHelper = true;
    }

    public function initFields_AdminConfigurationRequestHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AdminConfigurationRequestHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_ModifyTable_0();
        $this->initFields_AdminConfigurationRequestHelper();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
            $this->logUtil->putF_3($this->commonStrings->CONSTRUCTOR, $this, $this->commonStrings->CONSTRUCTOR);
        }
        $this->request = $pageContext->getRequest_0();
        return $this;
    }
    public function insert_0(): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, 'insert()');
            }
            $success = 'Successfully inserted AdminConfiguration';
            $adminConfigurationInterface = (new \org\allbinary\business\user\modules\admin\configuration\AdminConfiguration())->jinit_AdminConfiguration_1($this->request);
            $adminConfigurationInterface->write_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'insert()');
            }
            return $success;
        } catch (\Throwable $jxN68737) {
            $jcN68737 = \JR::caught($jxN68737);
            if (($jcN68737 is \java\lang\Exception)) {
                $e = $jcN68737;
            $error = 'Failed to created AdminConfiguration';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'insert()', $e);
            }
            return $error;
            } else {
                throw $jxN68737;
            }
        }
    }
    public function delete_0(): dynamic {
        try {
            $success = 'Successfully deleted AdminConfiguration';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'delete()');
            }
            return $success;
        } catch (\Throwable $jxN69320) {
            $jcN69320 = \JR::caught($jxN69320);
            if (($jcN69320 is \java\lang\Exception)) {
                $e = $jcN69320;
            $error = 'Failed to delete';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'delete()', $e);
            }
            return $error;
            } else {
                throw $jxN69320;
            }
        }
    }
    public function update_0(): dynamic {
        try {
            $success = 'Updated AdminConfiguration Successful';
            $adminConfigurationInterface = (new \org\allbinary\business\user\modules\admin\configuration\AdminConfiguration())->jinit_AdminConfiguration_1($this->request);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'update()');
            }
            return $success;
        } catch (\Throwable $jxN69704) {
            $jcN69704 = \JR::caught($jxN69704);
            if (($jcN69704 is \java\lang\Exception)) {
                $e = $jcN69704;
            $error = 'Failed to update';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return $error;
            } else {
                throw $jxN69704;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AdminConfigurationRequestHelper(): void {
    \admin\taghelpers\AdminConfigurationRequestHelper::jclinit();
}

