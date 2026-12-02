// Generated Code Do Not Modify
namespace admin\taghelpers;

class PermissionItemsRequestHelper extends \admin\taghelpers\ModifyTable {
    public dynamic $logUtil = null;
    public dynamic $basicItemData = null;
    public dynamic $request = null;
    public dynamic $id = null;
    public dynamic $enabled = null;
    public dynamic $number = null;
    public dynamic $who = null;
    public dynamic $what = null;
    public dynamic $type = null;
    public dynamic $remoteAddr = null;
    public dynamic $startTime = null;
    public dynamic $endTime = null;
    public dynamic $price = null;
    public dynamic $timeEntered = null;
    public dynamic $lastModified = null;
    public static bool $jci_PermissionItemsRequestHelper = false;

    public static function jclinit(): void {
        if (self::$jci_PermissionItemsRequestHelper) {
            return;
        }
        self::$jci_PermissionItemsRequestHelper = true;
    }

    public function initFields_PermissionItemsRequestHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->basicItemData = \org\allbinary\business\user\commerce\inventory\item\BasicItemData::getInstance_0();
        return $this;
    }
    public function jinit_PermissionItemsRequestHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_ModifyTable_0();
        $this->initFields_PermissionItemsRequestHelper();
        $this->request = $pageContext->getRequest_0();
        $this->getFormData_0();
        return $this;
    }
    public function getFormData_0(): void {
        $this->id = $this->request->getParameter_1($this->basicItemData->ID);
        $this->number = $this->request->getParameter_1($this->basicItemData->NUMBER);
        $this->enabled = $this->request->getParameter_1(\org\allbinary\business\entry\EntryData::getInstance_0()->ENABLE);
        $this->who = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\item\permission\PermissionItemData::$WHO);
        $this->what = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\item\permission\PermissionItemData::$WHAT);
        $this->type = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\item\permission\PermissionItemData::$TYPE);
        $this->remoteAddr = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\item\permission\PermissionItemData::$REMOTE_ADDR);
        $this->startTime = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\item\permission\PermissionItemData::$START_TIME);
        $this->endTime = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\item\permission\PermissionItemData::$END_TIME);
        $this->price = $this->request->getParameter_1($this->basicItemData->PRICE);
        $this->timeEntered = $this->request->getParameter_1(\org\allbinary\business\entry\EntryData::getInstance_0()->TIMECREATED);
        $this->lastModified = $this->request->getParameter_1(\org\allbinary\business\entry\EntryData::getInstance_0()->LASTMODIFIED);
    }
    public function getHashMap_0(): dynamic {
        $values = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $values->put_2($this->basicItemData->ID, $this->id);
        $values->put_2($this->basicItemData->NUMBER, $this->number);
        $values->put_2(\org\allbinary\business\entry\EntryData::getInstance_0()->ENABLE, $this->enabled);
        $values->put_2(\org\allbinary\business\user\commerce\inventory\item\permission\PermissionItemData::$WHO, $this->who);
        $values->put_2(\org\allbinary\business\user\commerce\inventory\item\permission\PermissionItemData::$WHAT, $this->what);
        $values->put_2(\org\allbinary\business\user\commerce\inventory\item\permission\PermissionItemData::$TYPE, $this->type);
        $values->put_2(\org\allbinary\business\user\commerce\inventory\item\permission\PermissionItemData::$REMOTE_ADDR, $this->remoteAddr);
        $values->put_2(\org\allbinary\business\user\commerce\inventory\item\permission\PermissionItemData::$START_TIME, $this->startTime);
        $values->put_2(\org\allbinary\business\user\commerce\inventory\item\permission\PermissionItemData::$END_TIME, $this->endTime);
        $values->put_2($this->basicItemData->PRICE, $this->price);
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
            $values->add_1($this->number);
            $values->add_1($this->enabled);
            $values->add_1($this->who);
            $values->add_1($this->what);
            $values->add_1($this->type);
            $values->add_1($this->remoteAddr);
            $values->add_1($this->startTime);
            $values->add_1($this->endTime);
            $values->add_1($this->price);
            $values->add_1($time);
            $values->add_1($time);
            \org\allbinary\data\tables\user\commerce\inventory\item\permissions\PermissionItemsEntityFactory::getInstance_0()->getPermissionItemsEntityInstance_0()->insert_1($values);
            $success = (('Successfully inserted ' . \JR::s($this->id)) . ' into items table');
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'insert()');
            }
            return $success;
        } catch (\Throwable $jxN73388) {
            $jcN73388 = \JR::caught($jxN73388);
            if (($jcN73388 is \java\lang\Exception)) {
                $e = $jcN73388;
            $error = (('Failed to insert ' . \JR::s($this->id)) . ' into items table');
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'inserts()', $e);
            }
            return $error;
            } else {
                throw $jxN73388;
            }
        }
    }
    public function delete_0(): dynamic {
        try {
            \org\allbinary\data\tables\user\commerce\inventory\item\permissions\PermissionItemsEntityFactory::getInstance_0()->getPermissionItemsEntityInstance_0()->delete_1($this->id);
            $success = 'Successfully deleted';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'delete()');
            }
            return $success;
        } catch (\Throwable $jxN74434) {
            $jcN74434 = \JR::caught($jxN74434);
            if (($jcN74434 is \java\lang\Exception)) {
                $e = $jcN74434;
            $error = 'Failed to delete';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'delete()', $e);
            }
            return $error;
            } else {
                throw $jxN74434;
            }
        }
    }
    public function update_0(): dynamic {
        try {
            $success = 'Update Pricing Successful';
            $values = $this->getHashMap_0();
            \org\allbinary\data\tables\user\commerce\inventory\item\permissions\PermissionItemsEntityFactory::getInstance_0()->getPermissionItemsEntityInstance_0()->update_1($values);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->id)->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE)->append_1($success)->toString_0(), $this, 'update()');
            }
            return $success;
        } catch (\Throwable $jxN74868) {
            $jcN74868 = \JR::caught($jxN74868);
            if (($jcN74868 is \java\lang\Exception)) {
                $e = $jcN74868;
            $error = ('Failed to update: ' . \JR::s($this->id));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return $error;
            } else {
                throw $jxN74868;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PermissionItemsRequestHelper(): void {
    \admin\taghelpers\PermissionItemsRequestHelper::jclinit();
}

