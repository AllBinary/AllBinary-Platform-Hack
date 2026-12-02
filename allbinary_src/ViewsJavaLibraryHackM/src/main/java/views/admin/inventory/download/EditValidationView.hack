// Generated Code Do Not Modify
namespace views\admin\inventory\download;

class EditValidationView extends \views\admin\inventory\download\DownloadableInventoryItemView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $downloadItemId = null;
    public static bool $jci_EditValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_EditValidationView) {
            return;
        }
        self::$jci_EditValidationView = true;
    }

    public function initFields_EditValidationView(): this {
        return $this;
    }
    public function jinit_EditValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_DownloadableInventoryItemView_2($transformInfoInterface, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        $this->initFields_EditValidationView();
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
        if ((($this->id === null) || (!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isNumber_1($this->id)))) {
            return false;
        }
        $this->itemInterface = \org\allbinary\data\tables\user\commerce\inventory\item\InventoryEntityFactory::getInstance_0()->getInventoryEntityInstance_0()->getItem_1($this->id);
        if (($this->itemInterface === null)) {
            return false;
        }
        $downloadable = \java\lang\Integer::parseInt_1($this->itemInterface->getDownloads_0());
        if (($downloadable != 0)) {
            $downloadItemsEntity = \org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntityFactory::getInstance_0()->getDownloadItemsEntityInstance_0();
            $vector = $downloadItemsEntity->getForItem_2($this->id, $this->downloadItemId);
            if (($vector->size_0() != 1)) {
                return false;
            }
            $this->downloadableItem = $vector->get_1(0);
        } else {
            return false;
        }
        return true;
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function validationInfo_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        if ((($this->id === null) || (!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isNumber_1($this->id)))) {
            $stringBuffer->append_1('Id is not valid.<br />');
        }
        if ((\org\allbinary\data\tables\user\commerce\inventory\item\InventoryEntityFactory::getInstance_0()->getInventoryEntityInstance_0()->getItem_1($this->id) === null)) {
            $stringBuffer->append_1('Item does not exist.<br />');
        }
        $downloadable = \java\lang\Integer::parseInt_1($this->itemInterface->getDownloads_0());
        if (($downloadable != 0)) {
            if (($this->downloadableItem === null)) {
                $stringBuffer->append_1('DownloadableItem does not exist for item.<br />');
            }
        } else {
            $stringBuffer->append_1('Item should not have DownloadableItem.<br />');
        }
        return $stringBuffer->toString_0();
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_EditValidationView(): void {
    \views\admin\inventory\download\EditValidationView::jclinit();
}

