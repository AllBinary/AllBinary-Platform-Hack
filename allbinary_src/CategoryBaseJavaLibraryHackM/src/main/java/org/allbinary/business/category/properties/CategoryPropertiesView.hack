// Generated Code Do Not Modify
namespace org\allbinary\business\category\properties;

class CategoryPropertiesView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $categoryPropertiesInterface = null;
    public static bool $jci_CategoryPropertiesView = false;

    public static function jclinit(): void {
        if (self::$jci_CategoryPropertiesView) {
            return;
        }
        self::$jci_CategoryPropertiesView = true;
    }

    public function initFields_CategoryPropertiesView(): this {
        return $this;
    }
    public function jinit_CategoryPropertiesView_1(dynamic $categoryPropertiesInterface): this {
        $this->jinit_Object_0();
        $this->initFields_CategoryPropertiesView();
        $this->categoryPropertiesInterface = $categoryPropertiesInterface;
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $categoryNode = $document->createElement_1(\org\allbinary\business\category\CategoryData::getInstance_0()->NAME);
        $newCategoryNode = $categoryNode;
        $newCategoryNode->setAttribute_2(\org\allbinary\business\category\CategoryData::getInstance_0()->LABEL, $this->categoryPropertiesInterface->getValue_0());
        return $categoryNode;
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryPropertiesView(): void {
    \org\allbinary\business\category\properties\CategoryPropertiesView::jclinit();
}

