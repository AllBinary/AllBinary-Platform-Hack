// Generated Code Do Not Modify
namespace org\allbinary\business\init;

class InitInfoEntity extends \org\allbinary\business\init\InitSql {
    public dynamic $NAME = null;
    public dynamic $NOTHING = null;
    public dynamic $tableName = null;
    public dynamic $tableData = null;
    public dynamic $NOT_IN_DB = null;
    public dynamic $METHOD_GET = null;
    public dynamic $METHOD_IS = null;
    public dynamic $METHOD_ADD = null;
    public dynamic $CREATED_SUCCESS = null;
    public dynamic $FAILED_TO_CREATE = null;
    public static bool $jci_InitInfoEntity = false;

    public static function jclinit(): void {
        if (self::$jci_InitInfoEntity) {
            return;
        }
        self::$jci_InitInfoEntity = true;
    }

    public function initFields_InitInfoEntity(): this {
        $this->NAME = 'InitInfoEntity';
        $this->NOTHING = 'NOTHING';
        $this->tableName = 'initdata';
        $this->NOT_IN_DB = 'Not In DB';
        $this->METHOD_GET = 'get()';
        $this->METHOD_IS = 'is()';
        $this->METHOD_ADD = 'add()';
        $this->CREATED_SUCCESS = ' Created Successfully';
        $this->FAILED_TO_CREATE = 'Failed to create ';
        return $this;
    }
    public function jinit_InitInfoEntity_0(): this {
        $this->jinit_InitSql_1((new \org\allbinary\business\init\db\UserDbInitInfo())->jinit_UserDbInitInfo_0());
        $this->initFields_InitInfoEntity();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->sqlStrings->CREATE_TABLE);
        $stringBuffer->append_1($this->tableName);
        $stringBuffer->append_1($this->sqlStrings->START);
        $stringBuffer->append_1($this->NOTHING);
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\org\allbinary\business\init\InitInfo::getInstance_0()->TESTING);
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\org\allbinary\business\init\InitInfo::getInstance_0()->TESTHTMLPATH);
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1(\org\allbinary\business\init\InitInfo::getInstance_0()->MAINPATH);
        $stringBuffer->append_1($this->sqlTypeStrings->MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer->append_1($this->sqlStrings->PRIMARY_KEY);
        $stringBuffer->append_1($this->NOTHING);
        $stringBuffer->append_1($this->sqlStrings->END);
        $this->tableData = $stringBuffer->toString_0();
        $this->setTable_1($this->tableName);
        return $this;
    }
    public function get_0(): bool {
        try {
            $keyAndValue = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $keyAndValue->put_2($this->NOTHING, $this->NOTHING);
            $hashMap = $this->getRow_1($keyAndValue);
            if (($hashMap !== null)) {
                \org\allbinary\business\init\InitInfo::getInstance_0()->set_1($hashMap);
                return true;
            } else {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADER)) {
                    \org\allbinary\logic\communication\log\PreLogUtil::put_3($this->NOT_IN_DB, $this->NAME, $this->METHOD_GET);
                }
                return false;
            }
        } catch (\Throwable $jxN72940) {
            $jcN72940 = \JR::caught($jxN72940);
            if (($jcN72940 is \java\lang\Exception)) {
                $e = $jcN72940;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADERERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this->NAME, $this->METHOD_GET, $e);
            }
            return false;
            } else {
                throw $jxN72940;
            }
        }
    }
    public function is_0(): bool {
        try {
            $keyAndValue = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $keyAndValue->put_2($this->NOTHING, $this->NOTHING);
            $hashMap = $this->getRow_1($keyAndValue);
            if (($hashMap !== null)) {
                return true;
            } else {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADER)) {
                    \org\allbinary\logic\communication\log\PreLogUtil::put_3($this->NOT_IN_DB, $this->NAME, $this->METHOD_IS);
                }
                return false;
            }
        } catch (\Throwable $jxN73497) {
            $jcN73497 = \JR::caught($jxN73497);
            if (($jcN73497 is \java\lang\Exception)) {
                $e = $jcN73497;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADERERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this->NAME, $this->METHOD_IS, $e);
            }
            return false;
            } else {
                throw $jxN73497;
            }
        }
    }
    public function update_0(): void {
        $this->updateWhere_3($this->NOTHING, $this->NOTHING, \org\allbinary\business\init\InitInfo::getInstance_0()->toHashMap_0());
    }
    public function add_0(): void {
        try {
            $values = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $values->add_1($this->NOTHING);
            $values->add_1(\org\allbinary\business\init\InitInfo::getInstance_0()->getTesting_0());
            $values->add_1(\org\allbinary\business\init\InitInfo::getInstance_0()->getTestHtmlPath_0());
            $values->add_1(\org\allbinary\business\init\InitInfo::getInstance_0()->getMainPath_0());
            $this->insert_1($values);
        } catch (\Throwable $jxN74099) {
            $jcN74099 = \JR::caught($jxN74099);
            if (($jcN74099 is \java\lang\Exception)) {
                $e = $jcN74099;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADERERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this->NAME, $this->METHOD_ADD, $e);
            }
            } else {
                throw $jxN74099;
            }
        }
    }
    public function createTable_0(): dynamic {
        if (parent::createTable_1($this->tableData)) {
            return (\JR::s($this->tableName) . \JR::s($this->CREATED_SUCCESS));
        } else {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->FAILED_TO_CREATE);
            $stringBuffer->append_1($this->tableData);
            $stringBuffer->append_1(\org\allbinary\logic\io\path\AbPathData::getInstance_0()->EXTENSION_SEP);
            return $stringBuffer->toString_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InitInfoEntity(): void {
    \org\allbinary\business\init\InitInfoEntity::jclinit();
}

