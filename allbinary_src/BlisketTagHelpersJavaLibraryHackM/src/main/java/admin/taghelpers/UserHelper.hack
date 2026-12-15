// Generated Code Do Not Modify
namespace admin\taghelpers;

class UserHelper extends \admin\taghelpers\Table {
    public dynamic $logUtil = null;
    public dynamic $hashMap = null;
    public dynamic $pageContext = null;
    public dynamic $request = null;
    public dynamic $path = null;
    public dynamic $portion = null;
    public static bool $jci_UserHelper = false;

    public static function jclinit(): void {
        if (self::$jci_UserHelper) {
            return;
        }
        self::$jci_UserHelper = true;
    }

    public function initFields_UserHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_UserHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_Table_0();
        $this->initFields_UserHelper();
        $this->hashMap = $hashMap;
        $this->pageContext = $pageContext;
        $this->request = $pageContext->getRequest_0();
        $this->path = (\JR::s(\org\allbinary\globals\URLGLOBALS::getMainPath_0()) . \JR::s(\org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->XSLPATH));
        $this->portion = (new \org\allbinary\business\installer\Portion())->jinit_Portion_1($hashMap);
        return $this;
    }
    public function delete_0(): dynamic {
        try {
            $requestHashMap = (new \org\allbinary\logic\communication\http\request\RequestParams())->jinit_RequestParams_1($this->request)->toHashMap_0();
            $userName = (new \org\allbinary\business\user\username\UserName())->jinit_UserName_1($requestHashMap);
            \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->deleteWhere_2(\org\allbinary\business\user\UserData::$USERNAME, $userName->get_0());
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1('Successfully Removed the user with ');
            $stringBuffer->append_1(\org\allbinary\business\user\UserData::$USERNAME);
            $stringBuffer->append_1('=');
            $stringBuffer->append_1($userName->get_0());
            $stringBuffer->append_1(' from to the user table');
            $success = $stringBuffer->toString_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'delete()');
            }
            return $success;
        } catch (\Throwable $jxN90098) {
            $jcN90098 = \JR::caught($jxN90098);
            if (($jcN90098 is \java\lang\Exception)) {
                $e = $jcN90098;
            $error = (('Failed to remove user with ' . \JR::s(\org\allbinary\business\user\UserData::$USERNAME)) . ' from User table');
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'delete()', $e);
            }
            return $error;
            } else {
                throw $jxN90098;
            }
        }
    }
    public function insert_0(): dynamic {
        try {
            $userInterface = \org\allbinary\business\user\NewUserFactory::getInstance_2($this->request, $this->hashMap);
            $enable = $this->hashMap->get_1(\org\allbinary\business\entry\EntryData::getInstance_0()->ENABLE);
            if ((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($enable))) {
                $userInterface->setEnable_1($enable);
            }
            $values = $userInterface->toVector_0();
            \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->insert_1($values);
            $success = 'New User Successfully added to the Users Table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'add()');
            }
            return $success;
        } catch (\Throwable $jxN90896) {
            $jcN90896 = \JR::caught($jxN90896);
            if (($jcN90896 is \java\lang\Exception)) {
                $e = $jcN90896;
            $error = 'Failed to add User';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'add()', $e);
            }
            return $error;
            } else {
                throw $jxN90896;
            }
        }
    }
    public function update_0(): dynamic {
        try {
            $user = \org\allbinary\business\user\NewUserFactory::getInstance_2($this->request, $this->hashMap);
            $values = $user->toHashMap_0();
            \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->update_2($user->getUserName_0(), $values);
            $success = 'New User Successfully added to the Users Table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'update()');
            }
            return $success;
        } catch (\Throwable $jxN91609) {
            $jcN91609 = \JR::caught($jxN91609);
            if (($jcN91609 is \java\lang\Exception)) {
                $e = $jcN91609;
            $error = 'Failed to add User';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return $error;
            } else {
                throw $jxN91609;
            }
        }
    }
    public function drop_0(): dynamic {
        try {
            $success = \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->dropTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                $this->logUtil->putF_3($success, $this, $this->commonStrings->DROP);
            }
            return $success;
        } catch (\Throwable $jxN92156) {
            $jcN92156 = \JR::caught($jxN92156);
            if (($jcN92156 is \java\lang\Exception)) {
                $e = $jcN92156;
            $error = 'Failed to drop user table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN92156;
            }
        }
    }
    public function create_0(): dynamic {
        try {
            $success = \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->createTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                $this->logUtil->putF_3($success, $this, 'create()');
            }
            return $success;
        } catch (\Throwable $jxN92590) {
            $jcN92590 = \JR::caught($jxN92590);
            if (($jcN92590 is \java\lang\Exception)) {
                $e = $jcN92590;
            $error = 'Failed to create user table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN92590;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->restoreTable_2(\org\allbinary\data\tables\user\UserEntityFactory::getInstance_0(), $this->portion);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'restore()');
            }
            return $result;
        } catch (\Throwable $jxN92994) {
            $jcN92994 = \JR::caught($jxN92994);
            if (($jcN92994 is \java\lang\Exception)) {
                $e = $jcN92994;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN92994;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->backupTable_1(\org\allbinary\data\tables\user\UserEntityFactory::getInstance_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $result;
        } catch (\Throwable $jxN93473) {
            $jcN93473 = \JR::caught($jxN93473);
            if (($jcN93473 is \java\lang\Exception)) {
                $e = $jcN93473;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN93473;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_UserHelper(): void {
    \admin\taghelpers\UserHelper::jclinit();
}

