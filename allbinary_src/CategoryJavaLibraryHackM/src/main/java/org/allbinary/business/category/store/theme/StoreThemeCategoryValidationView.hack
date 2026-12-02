// Generated Code Do Not Modify
namespace org\allbinary\business\category\store\theme;

class StoreThemeCategoryValidationView extends \org\allbinary\business\category\store\theme\StoreThemeCategoryView implements \org\allbinary\logic\control\validate\ValidationInterface {
    public static bool $jci_StoreThemeCategoryValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_StoreThemeCategoryValidationView) {
            return;
        }
        self::$jci_StoreThemeCategoryValidationView = true;
    }

    public function initFields_StoreThemeCategoryValidationView(): this {
        return $this;
    }
    public function jinit_StoreThemeCategoryValidationView_1(dynamic $categoryInterface): this {
        $this->jinit_StoreThemeCategoryView_1($categoryInterface);
        $this->initFields_StoreThemeCategoryValidationView();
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
        return 'Error';
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreThemeCategoryValidationView(): void {
    \org\allbinary\business\category\store\theme\StoreThemeCategoryValidationView::jclinit();
}

