// Generated Code Do Not Modify
namespace admin\taghelpers;

class CustomItemsRequestHelper extends \admin\taghelpers\ModifyTable {
    public dynamic $logUtil = null;
    public dynamic $basicItemData = null;
    public dynamic $request = null;
    public dynamic $id = null;
    public dynamic $className = null;
    public dynamic $packageName = null;
    public dynamic $timeEntered = null;
    public dynamic $lastModified = null;
    public static bool $jci_CustomItemsRequestHelper = false;

    public static function jclinit(): void {
        if (self::$jci_CustomItemsRequestHelper) {
            return;
        }
        self::$jci_CustomItemsRequestHelper = true;
    }

    public function initFields_CustomItemsRequestHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->basicItemData = \org\allbinary\business\user\commerce\inventory\item\BasicItemData::getInstance_0();
        return $this;
    }
    public function jinit_CustomItemsRequestHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_ModifyTable_0();
        $this->initFields_CustomItemsRequestHelper();
        $this->request = $pageContext->getRequest_0();
        $this->getFormData_0();
        return $this;
    }
    public function getFormData_0(): void {
        $this->id = $this->request->getParameter_1($this->basicItemData->ID);
        $this->className = $this->request->getParameter_1(\org\allbinary\business\DynamicObjectData::$NAME);
        $this->packageName = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\item\custom\CustomItemData::$PACKAGE);
        $this->timeEntered = $this->request->getParameter_1(\org\allbinary\business\entry\EntryData::getInstance_0()->TIMECREATED);
        $this->lastModified = $this->request->getParameter_1(\org\allbinary\business\entry\EntryData::getInstance_0()->LASTMODIFIED);
    }
    public function getHashMap_0(): dynamic {
        $values = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $values->put_2($this->basicItemData->ID, $this->id);
        $values->put_2(\org\allbinary\business\DynamicObjectData::$NAME, $this->className);
        $values->put_2(\org\allbinary\business\user\commerce\inventory\item\custom\CustomItemData::$PACKAGE, $this->packageName);
        $calendar = \java\util\Calendar::getInstance_0();
        $time = \JR::newString(\JN::toString_0(\JR::box('Long', $calendar->getTimeInMillis_0())));
        $values->put_2(\org\allbinary\business\entry\EntryData::getInstance_0()->LASTMODIFIED, $time);
        return $values;
    }
    public function insert_0(): dynamic {
        try {
            $calendar = \java\util\Calendar::getInstance_0();
            $time = \JR::newString(\JN::toString_0(\JR::box('Long', $calendar->getTimeInMillis_0())));
            $values = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $values->add_1($this->id);
            $values->add_1($this->className);
            $values->add_1($this->packageName);
            $values->add_1($time);
            $values->add_1($time);
            \org\allbinary\data\tables\user\commerce\inventory\item\customs\CustomItemsEntityFactory::getInstance_0()->getCustomItemsEntityInstance_0()->insert_1($values);
            $success = (('Successfully inserted ' . \JR::s($this->id)) . ' into items table');
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'insert()');
            }
            return $success;
        } catch (\Throwable $jxN72387) {
            $jcN72387 = \JR::caught($jxN72387);
            if (($jcN72387 is \java\lang\Exception)) {
                $e = $jcN72387;
            $error = (('Failed to insert ' . \JR::s($this->id)) . ' into items table');
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'inserts()', $e);
            }
            return $error;
            } else {
                throw $jxN72387;
            }
        }
    }
    public function delete_0(): dynamic {
        try {
            \org\allbinary\data\tables\user\commerce\inventory\item\customs\CustomItemsEntityFactory::getInstance_0()->getCustomItemsEntityInstance_0()->delete_1($this->id);
            $success = 'Successfully deleted';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'delete()');
            }
            return $success;
        } catch (\Throwable $jxN73195) {
            $jcN73195 = \JR::caught($jxN73195);
            if (($jcN73195 is \java\lang\Exception)) {
                $e = $jcN73195;
            $error = 'Failed to delete';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'delete()', $e);
            }
            return $error;
            } else {
                throw $jxN73195;
            }
        }
    }
    public function update_0(): dynamic {
        try {
            $success = 'Update Pricing Successful';
            $values = $this->getHashMap_0();
            \org\allbinary\data\tables\user\commerce\inventory\item\customs\CustomItemsEntityFactory::getInstance_0()->getCustomItemsEntityInstance_0()->update_1($values);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->id)->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE)->append_1($success)->toString_0(), $this, 'update()');
            }
            return $success;
        } catch (\Throwable $jxN73629) {
            $jcN73629 = \JR::caught($jxN73629);
            if (($jcN73629 is \java\lang\Exception)) {
                $e = $jcN73629;
            $error = ('Failed to update: ' . \JR::s($this->id));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return $error;
            } else {
                throw $jxN73629;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomItemsRequestHelper(): void {
    \admin\taghelpers\CustomItemsRequestHelper::jclinit();
}

