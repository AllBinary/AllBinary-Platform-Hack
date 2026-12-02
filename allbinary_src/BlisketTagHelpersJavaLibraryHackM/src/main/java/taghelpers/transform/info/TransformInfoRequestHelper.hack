// Generated Code Do Not Modify
namespace taghelpers\transform\info;

class TransformInfoRequestHelper extends \admin\taghelpers\ModifyTable {
    public dynamic $logUtil = null;
    public dynamic $transformInfoInterface = null;
    public static bool $jci_TransformInfoRequestHelper = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoRequestHelper) {
            return;
        }
        self::$jci_TransformInfoRequestHelper = true;
    }

    public function initFields_TransformInfoRequestHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TransformInfoRequestHelper_2(dynamic $propertiesHashMap, dynamic $pageContext): this {
        $this->jinit_ModifyTable_0();
        $this->initFields_TransformInfoRequestHelper();
        $this->transformInfoInterface = (new \org\allbinary\logic\visual\transform\info\TransformInfoHttpStoreNoManipulation())->jinit_TransformInfoHttpStoreNoManipulation_2($propertiesHashMap, $pageContext);
        return $this;
    }
    public function update_0(): dynamic {
        try {
            $success = 'Updated Successfully';
            $hashMapData = $this->transformInfoInterface->toHashMap_0();
            \org\allbinary\data\tables\transform\info\TransformInfoEntityBuilder::getInstance_0()->update_1($hashMapData);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'update()');
            }
            return $success;
        } catch (\Throwable $jxN70761) {
            $jcN70761 = \JR::caught($jxN70761);
            if (($jcN70761 is \java\lang\Exception)) {
                $e = $jcN70761;
            $error = 'Failed to update storefronts table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return $error;
            } else {
                throw $jxN70761;
            }
        }
    }
    public function insert_0(): dynamic {
        try {
            $success = 'Added TransformInfo Successfully';
            $values = $this->transformInfoInterface->toVector_0();
            \org\allbinary\data\tables\transform\info\TransformInfoEntityBuilder::getInstance_0()->insert_1($values);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'insert()');
            }
            return $success;
        } catch (\Throwable $jxN71230) {
            $jcN71230 = \JR::caught($jxN71230);
            if (($jcN71230 is \java\lang\Exception)) {
                $e = $jcN71230;
            $error = 'Failed to add storefronts table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'insert()', $e);
            }
            return $error;
            } else {
                throw $jxN71230;
            }
        }
    }
    public function delete_0(): dynamic {
        try {
            $success = 'Delete Successfully';
            \org\allbinary\data\tables\transform\info\TransformInfoEntityBuilder::getInstance_0()->delete_1($this->transformInfoInterface->getKey_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'delete()');
            }
            return $success;
        } catch (\Throwable $jxN71699) {
            $jcN71699 = \JR::caught($jxN71699);
            if (($jcN71699 is \java\lang\Exception)) {
                $e = $jcN71699;
            $error = 'Failed to delete storefronts table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'delete()', $e);
            }
            return $error;
            } else {
                throw $jxN71699;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoRequestHelper(): void {
    \taghelpers\transform\info\TransformInfoRequestHelper::jclinit();
}

