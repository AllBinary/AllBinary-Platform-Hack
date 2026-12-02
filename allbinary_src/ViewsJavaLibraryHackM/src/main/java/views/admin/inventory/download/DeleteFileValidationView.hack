// Generated Code Do Not Modify
namespace views\admin\inventory\download;

class DeleteFileValidationView extends \views\admin\inventory\download\DownloadableInventoryItemView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $downloadItemId = null;
    public static bool $jci_DeleteFileValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_DeleteFileValidationView) {
            return;
        }
        self::$jci_DeleteFileValidationView = true;
    }

    public function initFields_DeleteFileValidationView(): this {
        return $this;
    }
    public function jinit_DeleteFileValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_DownloadableInventoryItemView_2($transformInfoInterface, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        $this->initFields_DeleteFileValidationView();
        $this->getFormData_0();
        return $this;
    }
    public function getFormData_0(): void {
        $hashMap = (new \org\allbinary\logic\communication\http\request\RequestParams())->jinit_RequestParams_1($this->request)->toHashMap_0();
        if (($hashMap === null)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Request Params Found'));
        }
        $this->id = $hashMap->get_1($this->basicItemData->ID);
        $this->downloadItemId = $hashMap->get_1(\org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::$ID);
    }
    public function isValid_0(): dynamic {
        try {
            if ((($this->id === null) || (!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isNumber_1($this->id)))) {
                return false;
            }
            $inventoryEntity = \org\allbinary\data\tables\user\commerce\inventory\item\InventoryEntityFactory::getInstance_0()->getInventoryEntityInstance_0();
            $this->itemInterface = $inventoryEntity->getItem_1($this->id);
            if (($this->itemInterface === null)) {
                return false;
            }
            $downloadItemsEntity = \org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntityFactory::getInstance_0()->getDownloadItemsEntityInstance_0();
            $vector = $downloadItemsEntity->getForItem_2($this->id, $this->downloadItemId);
            if (($vector->size_0() != 1)) {
                return false;
            }
            return true;
        } catch (\Throwable $jxN74320) {
            $jcN74320 = \JR::caught($jxN74320);
            if (($jcN74320 is \java\lang\Exception)) {
                $e = $jcN74320;
            return false;
            } else {
                throw $jxN74320;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if ((($this->id === null) || (!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isNumber_1($this->id)))) {
                $stringBuffer->append_1('Id is not valid.<br />');
            }
            if ((\org\allbinary\data\tables\user\commerce\inventory\item\InventoryEntityFactory::getInstance_0()->getInventoryEntityInstance_0()->getItem_1($this->id) === null)) {
                $stringBuffer->append_1('Item does not exist.<br />');
            }
            $downloadItemsEntity = \org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntityFactory::getInstance_0()->getDownloadItemsEntityInstance_0();
            $vector = $downloadItemsEntity->getForItem_2($this->id, $this->downloadItemId);
            if (($vector->size_0() == 0)) {
                $stringBuffer->append_1('DownloadItem does not exist.<br />');
            }
            if (($vector->size_0() > 1)) {
                $stringBuffer->append_1('To Many DownloadItems exist.<br />');
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN74950) {
            $jcN74950 = \JR::caught($jxN74950);
            if (($jcN74950 is \java\lang\Exception)) {
                $e = $jcN74950;
            return 'Unkown Validation Error.<br />';
            } else {
                throw $jxN74950;
            }
        }
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_DeleteFileValidationView(): void {
    \views\admin\inventory\download\DeleteFileValidationView::jclinit();
}

