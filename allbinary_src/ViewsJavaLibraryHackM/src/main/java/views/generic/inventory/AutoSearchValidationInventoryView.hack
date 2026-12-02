// Generated Code Do Not Modify
namespace views\generic\inventory;

class AutoSearchValidationInventoryView extends \views\generic\inventory\InventorySearch {
    public static bool $jci_AutoSearchValidationInventoryView = false;

    public static function jclinit(): void {
        if (self::$jci_AutoSearchValidationInventoryView) {
            return;
        }
        self::$jci_AutoSearchValidationInventoryView = true;
    }

    public function initFields_AutoSearchValidationInventoryView(): this {
        return $this;
    }
    public function jinit_AutoSearchValidationInventoryView_1(dynamic $searchRequest): this {
        $this->jinit_InventorySearch_1($searchRequest);
        $this->initFields_AutoSearchValidationInventoryView();
        return $this;
    }
    public function isValid_0(): dynamic {
        return true;
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function validationInfo_0(): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_AutoSearchValidationInventoryView(): void {
    \views\generic\inventory\AutoSearchValidationInventoryView::jclinit();
}

