// Generated Code Do Not Modify
namespace admin\taghelpers;

class StoreFrontsHelper extends \admin\taghelpers\BasicTable {
    public dynamic $logUtil = null;
    public dynamic $portion = null;
    public dynamic $commonPhoneStrings = null;
    public static bool $jci_StoreFrontsHelper = false;
    public static dynamic $CLASS = 'class';
    public static dynamic $TEXT = 'text';

    public static function jclinit(): void {
        if (self::$jci_StoreFrontsHelper) {
            return;
        }
        self::$jci_StoreFrontsHelper = true;
    }

    public function initFields_StoreFrontsHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonPhoneStrings = \org\allbinary\string\CommonPhoneStrings::getInstance_0();
        return $this;
    }
    public function jinit_StoreFrontsHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_BasicTable_0();
        $this->initFields_StoreFrontsHelper();
        $this->portion = (new \org\allbinary\business\installer\Portion())->jinit_Portion_1($hashMap);
        return $this;
    }
    public function drop_0(): dynamic {
        try {
            $success = \org\allbinary\data\tables\context\module\storefronts\StoreFrontsEntityFactory::getInstance_0()->getStoreFrontsEntityInstance_0()->dropTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, $this->commonStrings->DROP);
            }
            return $success;
        } catch (\Throwable $jxN70764) {
            $jcN70764 = \JR::caught($jxN70764);
            if (($jcN70764 is \java\lang\Exception)) {
                $e = $jcN70764;
            $error = 'Failed to drop storefronts table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN70764;
            }
        }
    }
    public function create_0(): dynamic {
        try {
            $success = \org\allbinary\data\tables\context\module\storefronts\StoreFrontsEntityFactory::getInstance_0()->getStoreFrontsEntityInstance_0()->createTable_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'create()');
            }
            return $success;
        } catch (\Throwable $jxN71206) {
            $jcN71206 = \JR::caught($jxN71206);
            if (($jcN71206 is \java\lang\Exception)) {
                $e = $jcN71206;
            $error = 'Failed to create new storefronts table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN71206;
            }
        }
    }
    public function restore_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->restoreTable_2(\org\allbinary\data\tables\context\module\storefronts\StoreFrontsEntityFactory::getInstance_0()->getStoreFrontsEntityInstance_0(), $this->portion);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'restore()');
            }
            return $result;
        } catch (\Throwable $jxN71615) {
            $jcN71615 = \JR::caught($jxN71615);
            if (($jcN71615 is \java\lang\Exception)) {
                $e = $jcN71615;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN71615;
            }
        }
    }
    public function backup_0(): dynamic {
        try {
            $success = 'Restore Successful';
            $result = \org\allbinary\logic\communication\sql\AbSqlTableUtil::getInstance_0()->backupTable_1(\org\allbinary\data\tables\context\module\storefronts\StoreFrontsEntityFactory::getInstance_0()->getStoreFrontsEntityInstance_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'backup()');
            }
            return $result;
        } catch (\Throwable $jxN72099) {
            $jcN72099 = \JR::caught($jxN72099);
            if (($jcN72099 is \java\lang\Exception)) {
                $e = $jcN72099;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN72099;
            }
        }
    }
    public function generateSelect_0(): dynamic {
        try {
            $success = \org\allbinary\string\CommonSeps::getInstance_0()->SPACE;
            $storeNamesVector = \org\allbinary\data\tables\context\module\storefronts\StoreFrontsEntityFactory::getInstance_0()->getStoreFrontsEntityInstance_0()->getStoreFrontNames_0();
            $storeSelect = (new \org\allbinary\logic\visual\dhtml\html\select\HtmlSelect())->jinit_HtmlSelect_4(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, $this->commonPhoneStrings->ONE, \org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->SELECTSTORENAME, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
            $storeSelect->addAttribute_2(self::$CLASS, self::$TEXT);
            $size = $storeNamesVector->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $storeName = $storeNamesVector->get_1($index);
                $storeSelect->addOption_1($storeName);
            }
            $success = (\JR::str($success) . \JR::str($storeSelect));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'generateSelect()');
            }
            return $success;
        } catch (\Throwable $jxN72706) {
            $jcN72706 = \JR::caught($jxN72706);
            if (($jcN72706 is \java\lang\Exception)) {
                $e = $jcN72706;
            $error = 'Failed to generate storefronts select';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'generateSelect()', $e);
            }
            return $error;
            } else {
                throw $jxN72706;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontsHelper(): void {
    \admin\taghelpers\StoreFrontsHelper::jclinit();
}

