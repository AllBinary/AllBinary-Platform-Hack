// Generated Code Do Not Modify
namespace org\allbinary\data\tables\workflow;

class WorkFlowEntity extends \org\allbinary\logic\communication\sql\AbSqlBean implements \org\allbinary\data\tables\workflow\WorkFlowEntityInterface {
    public dynamic $logUtil = null;
    public dynamic $abeClientInformation = null;
    public dynamic $tableName = null;
    public dynamic $METHOD_GET = null;
    public dynamic $METHOD_UPDATE = null;
    public static bool $jci_WorkFlowEntity = false;

    public static function jclinit(): void {
        if (self::$jci_WorkFlowEntity) {
            return;
        }
        self::$jci_WorkFlowEntity = true;
    }

    public function initFields_WorkFlowEntity(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        $this->tableName = 'workflows';
        $this->METHOD_GET = 'get()';
        $this->METHOD_UPDATE = 'update';
        return $this;
    }
    public function jinit_WorkFlowEntity_0(): this {
        $this->jinit_AbSqlBean_1((new \org\allbinary\business\init\db\UserDbInitInfo())->jinit_UserDbInitInfo_0());
        $this->initFields_WorkFlowEntity();
        $this->setTableName_1($this->tableName);
        return $this;
    }
    public function insert_1(dynamic $values): void {
        try {
            parent::insert_1($values);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, $this->INSERT);
            }
        } catch (\Throwable $jxN73971) {
            $jcN73971 = \JR::caught($jxN73971);
            if (($jcN73971 is \java\lang\Exception)) {
                $e = $jcN73971;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->INSERT, $e);
            }
            } else {
                throw $jxN73971;
            }
        }
    }
    public function delete_2(dynamic $name, dynamic $storeName): void {
        try {
            $keysAndValues = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $keysAndValues->put_2(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->NAME, $name);
            $keysAndValues->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $storeName);
            parent::deleteWhere_1($keysAndValues);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->putF_3($this->commonStrings->SUCCESS, $this, $this->commonStrings->delete);
            }
        } catch (\Throwable $jxN74336) {
            $jcN74336 = \JR::caught($jxN74336);
            if (($jcN74336 is \java\lang\Exception)) {
                $e = $jcN74336;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->commonStrings->delete, $e);
            }
            } else {
                throw $jxN74336;
            }
        }
    }
    public function get_2(dynamic $name, dynamic $storeName): dynamic {
        try {
            $keysAndValues = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $keysAndValues->put_2(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->NAME, $name);
            $keysAndValues->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $storeName);
            $hashMap = parent::getRow_1($keysAndValues);
            return \org\allbinary\logic\control\workflow\DbWorkFlowFactory::getInstance_0()->getInstance_2($this->abeClientInformation, $hashMap);
        } catch (\Throwable $jxN74915) {
            $jcN74915 = \JR::caught($jxN74915);
            if (($jcN74915 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN74915;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->METHOD_GET, $e);
            }
            throw \JR::t($e);
            } else if (($jcN74915 is \java\lang\Exception)) {
                $e = $jcN74915;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->METHOD_GET, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN74915;
            }
        }
    }
    public function get_1(dynamic $storeName): dynamic {
        try {
            $workFlowsVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $keysAndValues = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $keysAndValues->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $storeName);
            $hashMapVector = parent::getRows_1($keysAndValues);
            $size = $hashMapVector->size_0();
            $i = 0;
            for (; ($i < $size); $i = \JR::i32($i + 1)) {
                $workFlowHashMap = $hashMapVector->get_1($i);
                if (($workFlowHashMap !== null)) {
                    $workFlowsVector->add_1(\org\allbinary\logic\control\workflow\DbWorkFlowFactory::getInstance_0()->getInstance_2($this->abeClientInformation, $workFlowHashMap));
                }
            }
            return $workFlowsVector;
        } catch (\Throwable $jxN75648) {
            $jcN75648 = \JR::caught($jxN75648);
            if (($jcN75648 is \java\lang\Exception)) {
                $e = $jcN75648;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->METHOD_GET, $e);
            }
            return null;
            } else {
                throw $jxN75648;
            }
        }
    }
    public function update_1(dynamic $updatedValues): void {
        try {
            $wherekeysAndValues = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $wherekeysAndValues->put_2(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->NAME, $updatedValues->get_1(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->NAME));
            $wherekeysAndValues->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $updatedValues->get_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME));
            parent::updateWhere_2($wherekeysAndValues, $updatedValues);
        } catch (\Throwable $jxN76355) {
            $jcN76355 = \JR::caught($jxN76355);
            if (($jcN76355 is \java\lang\Exception)) {
                $e = $jcN76355;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->METHOD_UPDATE, $e);
            }
            } else {
                throw $jxN76355;
            }
        }
    }
    public function createTableStatement_0(): dynamic {
        $workFlowData = \org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->CREATE_TABLE)->append_1($this->tableName)->append_1($this->sqlStrings->START)->append_1($workFlowData->NAME)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1(\org\allbinary\business\DynamicObjectData::$NAME)->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL)->append_1($workFlowData->DATA)->append_1($this->sqlTypeStrings->BLOB_NOT_NULL)->append_1(\org\allbinary\business\entry\EntryData::getInstance_0()->TIMECREATED)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1(\org\allbinary\business\entry\EntryData::getInstance_0()->LASTMODIFIED)->append_1($this->sqlTypeStrings->MAX_BIG_INT_UNSIGNED_NOT_NULL)->append_1($this->sqlStrings->PRIMARY_KEY)->append_1($workFlowData->NAME)->append_1($this->sqlStrings->END);
        return $stringBuffer->toString_0();
    }
    public function createTable_0(): dynamic {
        return parent::createTable_1($this->createTableStatement_0());
    }
    public function dropTable_0(): dynamic {
        return parent::dropTable_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkFlowEntity(): void {
    \org\allbinary\data\tables\workflow\WorkFlowEntity::jclinit();
}

