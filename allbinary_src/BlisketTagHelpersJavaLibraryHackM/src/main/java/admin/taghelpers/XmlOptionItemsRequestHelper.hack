// Generated Code Do Not Modify
namespace admin\taghelpers;

class XmlOptionItemsRequestHelper extends \admin\taghelpers\ModifyTable {
    public dynamic $logUtil = null;
    public dynamic $basicItemData = null;
    public dynamic $request = null;
    public dynamic $id = null;
    public dynamic $xmlFileStatus = null;
    public dynamic $optionXmlFile = null;
    public dynamic $timeEntered = null;
    public dynamic $lastModified = null;
    public static bool $jci_XmlOptionItemsRequestHelper = false;

    public static function jclinit(): void {
        if (self::$jci_XmlOptionItemsRequestHelper) {
            return;
        }
        self::$jci_XmlOptionItemsRequestHelper = true;
    }

    public function initFields_XmlOptionItemsRequestHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->basicItemData = \org\allbinary\business\user\commerce\inventory\item\BasicItemData::getInstance_0();
        return $this;
    }
    public function jinit_XmlOptionItemsRequestHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_ModifyTable_0();
        $this->initFields_XmlOptionItemsRequestHelper();
        $this->request = $pageContext->getRequest_0();
        $this->getFormData_0();
        return $this;
    }
    public function getFormData_0(): void {
        $this->id = $this->request->getParameter_1($this->basicItemData->ID);
        $this->xmlFileStatus = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\item\option\XmlOptionItemData::$XML_FILE_STATUS);
        $this->optionXmlFile = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\item\option\XmlOptionItemData::$OPTION_XML_FILE);
        $this->timeEntered = $this->request->getParameter_1(\org\allbinary\business\entry\EntryData::getInstance_0()->TIMECREATED);
        $this->lastModified = $this->request->getParameter_1(\org\allbinary\business\entry\EntryData::getInstance_0()->LASTMODIFIED);
    }
    public function getHashMap_0(): dynamic {
        $values = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $values->put_2($this->basicItemData->ID, $this->id);
        $values->put_2(\org\allbinary\business\user\commerce\inventory\item\option\XmlOptionItemData::$XML_FILE_STATUS, $this->xmlFileStatus);
        $values->put_2(\org\allbinary\business\user\commerce\inventory\item\option\XmlOptionItemData::$OPTION_XML_FILE, $this->optionXmlFile);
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
            $values->add_1($this->xmlFileStatus);
            $values->add_1($this->optionXmlFile);
            $values->add_1($time);
            $values->add_1($time);
            \org\allbinary\data\tables\user\commerce\inventory\item\options\XmlOptionItemsEntityFactory::getInstance_0()->getXmlOptionItemsEntityInstance_0()->insert_1($values);
            $success = (('Successfully inserted ' . \JR::s($this->id)) . ' into items table');
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'insert()');
            }
            return $success;
        } catch (\Throwable $jxN72351) {
            $jcN72351 = \JR::caught($jxN72351);
            if (($jcN72351 is \java\lang\Exception)) {
                $e = $jcN72351;
            $error = (('Failed to insert ' . \JR::s($this->id)) . ' into items table');
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'inserts()', $e);
            }
            return $error;
            } else {
                throw $jxN72351;
            }
        }
    }
    public function delete_0(): dynamic {
        try {
            \org\allbinary\data\tables\user\commerce\inventory\item\options\XmlOptionItemsEntityFactory::getInstance_0()->getXmlOptionItemsEntityInstance_0()->delete_1($this->id);
            $success = 'Successfully deleted';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'delete()');
            }
            return $success;
        } catch (\Throwable $jxN73159) {
            $jcN73159 = \JR::caught($jxN73159);
            if (($jcN73159 is \java\lang\Exception)) {
                $e = $jcN73159;
            $error = 'Failed to delete';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'delete()', $e);
            }
            return $error;
            } else {
                throw $jxN73159;
            }
        }
    }
    public function update_0(): dynamic {
        try {
            $success = 'Update Successful';
            $values = $this->getHashMap_0();
            \org\allbinary\data\tables\user\commerce\inventory\item\options\XmlOptionItemsEntityFactory::getInstance_0()->getXmlOptionItemsEntityInstance_0()->update_1($values);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->id)->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE)->append_1($success)->toString_0(), $this, 'update()');
            }
            return $success;
        } catch (\Throwable $jxN73593) {
            $jcN73593 = \JR::caught($jxN73593);
            if (($jcN73593 is \java\lang\Exception)) {
                $e = $jcN73593;
            $error = ('Failed to update: ' . \JR::s($this->id));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return $error;
            } else {
                throw $jxN73593;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_XmlOptionItemsRequestHelper(): void {
    \admin\taghelpers\XmlOptionItemsRequestHelper::jclinit();
}

