// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement\search\category;

class BasicAdvertisementCategory extends \java\lang\Object_ implements \org\allbinary\business\advertisement\search\category\AdvertisementCategoryInterface {
    public dynamic $categoryId = null;
    public static bool $jci_BasicAdvertisementCategory = false;

    public static function jclinit(): void {
        if (self::$jci_BasicAdvertisementCategory) {
            return;
        }
        self::$jci_BasicAdvertisementCategory = true;
    }

    public function initFields_BasicAdvertisementCategory(): this {
        return $this;
    }
    public function jinit_BasicAdvertisementCategory_1(dynamic $categoryId): this {
        $this->jinit_Object_0();
        $this->initFields_BasicAdvertisementCategory();
        $this->categoryId = $categoryId;
        return $this;
    }
    public function toString_0(): dynamic {
        return $this->categoryId;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicAdvertisementCategory(): void {
    \org\allbinary\business\advertisement\search\category\BasicAdvertisementCategory::jclinit();
}

