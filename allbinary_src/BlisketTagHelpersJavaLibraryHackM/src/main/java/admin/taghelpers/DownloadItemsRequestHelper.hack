// Generated Code Do Not Modify
namespace admin\taghelpers;

class DownloadItemsRequestHelper extends \admin\taghelpers\ModifyTable {
    public dynamic $logUtil = null;
    public dynamic $downloadableItem = null;
    public static bool $jci_DownloadItemsRequestHelper = false;

    public static function jclinit(): void {
        if (self::$jci_DownloadItemsRequestHelper) {
            return;
        }
        self::$jci_DownloadItemsRequestHelper = true;
    }

    public function initFields_DownloadItemsRequestHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_DownloadItemsRequestHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_ModifyTable_0();
        $this->initFields_DownloadItemsRequestHelper();
        $inventoryTag = $hashMap->get_1(\admin\tags\AbTagData::$PARENT);
        $inventoryItemViewParentTagHelper = \admin\taghelpers\InventoryItemViewParentTagHelper::getInstance_0();
        $downloadableInventoryItemView = $inventoryItemViewParentTagHelper->getDownloadableInventoryItemView_1($inventoryTag);
        $this->downloadableItem = $downloadableInventoryItemView->getDownloadableItem_0();
        return $this;
    }
    public function insert_0(): dynamic {
        try {
            $vector = $this->downloadableItem->toVector_0();
            \org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntityFactory::getInstance_0()->getDownloadItemsEntityInstance_0()->insert_1($vector);
            $success = (('Successfully inserted ' . \JR::s($this->downloadableItem->getId_0())) . ' into downloaditems table');
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'insert()');
            }
            return $success;
        } catch (\Throwable $jxN72003) {
            $jcN72003 = \JR::caught($jxN72003);
            if (($jcN72003 is \java\lang\Exception)) {
                $e = $jcN72003;
            $error = (('Failed to insert ' . \JR::s($this->downloadableItem->getId_0())) . ' into downloaditems table');
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'inserts()', $e);
            }
            return $error;
            } else {
                throw $jxN72003;
            }
        }
    }
    public function delete_0(): dynamic {
        try {
            \org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntityFactory::getInstance_0()->getDownloadItemsEntityInstance_0()->delete_1($this->downloadableItem->getId_0());
            $success = 'Successfully deleted';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'delete()');
            }
            return $success;
        } catch (\Throwable $jxN72546) {
            $jcN72546 = \JR::caught($jxN72546);
            if (($jcN72546 is \java\lang\Exception)) {
                $e = $jcN72546;
            $error = 'Failed to delete';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'delete()', $e);
            }
            return $error;
            } else {
                throw $jxN72546;
            }
        }
    }
    public function update_0(): dynamic {
        try {
            $success = 'Update Successful';
            $values = $this->downloadableItem->toHashMap_0();
            \org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntityFactory::getInstance_0()->getDownloadItemsEntityInstance_0()->update_1($values);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3(((\JR::s($this->downloadableItem->getId_0()) . \JR::s(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE)) . \JR::s($success)), $this, 'update()');
            }
            return $success;
        } catch (\Throwable $jxN72988) {
            $jcN72988 = \JR::caught($jxN72988);
            if (($jcN72988 is \java\lang\Exception)) {
                $e = $jcN72988;
            $error = ('Failed to update: ' . \JR::s($this->downloadableItem->getId_0()));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return $error;
            } else {
                throw $jxN72988;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DownloadItemsRequestHelper(): void {
    \admin\taghelpers\DownloadItemsRequestHelper::jclinit();
}

