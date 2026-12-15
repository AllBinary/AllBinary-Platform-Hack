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
        } catch (\Throwable $jxN70807) {
            $jcN70807 = \JR::caught($jxN70807);
            if (($jcN70807 is \java\lang\Exception)) {
                $e = $jcN70807;
            $error = 'Failed to drop storefronts table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->DROP, $e);
            }
            return $error;
            } else {
                throw $jxN70807;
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
        } catch (\Throwable $jxN71249) {
            $jcN71249 = \JR::caught($jxN71249);
            if (($jcN71249 is \java\lang\Exception)) {
                $e = $jcN71249;
            $error = 'Failed to create new storefronts table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create()', $e);
            }
            return $error;
            } else {
                throw $jxN71249;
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
        } catch (\Throwable $jxN71658) {
            $jcN71658 = \JR::caught($jxN71658);
            if (($jcN71658 is \java\lang\Exception)) {
                $e = $jcN71658;
            $error = 'Failed to restore backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'restore()', $e);
            }
            return $error;
            } else {
                throw $jxN71658;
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
        } catch (\Throwable $jxN72142) {
            $jcN72142 = \JR::caught($jxN72142);
            if (($jcN72142 is \java\lang\Exception)) {
                $e = $jcN72142;
            $error = 'Failed to make backup';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            }
            return $error;
            } else {
                throw $jxN72142;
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
        } catch (\Throwable $jxN72749) {
            $jcN72749 = \JR::caught($jxN72749);
            if (($jcN72749 is \java\lang\Exception)) {
                $e = $jcN72749;
            $error = 'Failed to generate storefronts select';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'generateSelect()', $e);
            }
            return $error;
            } else {
                throw $jxN72749;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontsHelper(): void {
    \admin\taghelpers\StoreFrontsHelper::jclinit();
}

