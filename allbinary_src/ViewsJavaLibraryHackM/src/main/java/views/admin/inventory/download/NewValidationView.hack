// Generated Code Do Not Modify
namespace views\admin\inventory\download;

class NewValidationView extends \views\admin\inventory\download\DownloadableInventoryItemView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public static bool $jci_NewValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_NewValidationView) {
            return;
        }
        self::$jci_NewValidationView = true;
    }

    public function initFields_NewValidationView(): this {
        return $this;
    }
    public function jinit_NewValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_DownloadableInventoryItemView_2($transformInfoInterface, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        $this->initFields_NewValidationView();
        $this->itemInterface = (new \org\allbinary\business\user\commerce\inventory\item\BasicItem())->jinit_BasicItem_0();
        $this->downloadableItem = (new \org\allbinary\business\user\commerce\inventory\item\download\DownloadableItem())->jinit_DownloadableItem_1($this->itemInterface->getId_0());
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            return true;
        } catch (\Throwable $jxN70558) {
            $jcN70558 = \JR::caught($jxN70558);
            if (($jcN70558 is \java\lang\Exception)) {
                $e = $jcN70558;
            return false;
            } else {
                throw $jxN70558;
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
        return 'Error Creating New Downloadable Item';
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_NewValidationView(): void {
    \views\admin\inventory\download\NewValidationView::jclinit();
}

