// Generated Code Do Not Modify
namespace org\allbinary\business\category\store\theme;

class StoreThemeCategoryPathValidationView extends \org\allbinary\business\category\store\theme\StoreThemeCategoryPathView implements \org\allbinary\logic\control\validate\ValidationInterface {
    public static bool $jci_StoreThemeCategoryPathValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_StoreThemeCategoryPathValidationView) {
            return;
        }
        self::$jci_StoreThemeCategoryPathValidationView = true;
    }

    public function initFields_StoreThemeCategoryPathValidationView(): this {
        return $this;
    }
    public function jinit_StoreThemeCategoryPathValidationView_1(dynamic $categoryInterface): this {
        $this->jinit_StoreThemeCategoryPathView_1($categoryInterface);
        $this->initFields_StoreThemeCategoryPathValidationView();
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
function jclinit_StoreThemeCategoryPathValidationView(): void {
    \org\allbinary\business\category\store\theme\StoreThemeCategoryPathValidationView::jclinit();
}

