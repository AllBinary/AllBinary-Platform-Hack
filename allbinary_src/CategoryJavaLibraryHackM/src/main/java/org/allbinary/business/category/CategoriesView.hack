// Generated Code Do Not Modify
namespace org\allbinary\business\category;

class CategoriesView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $categoryInterface = null;
    public static bool $jci_CategoriesView = false;

    public static function jclinit(): void {
        if (self::$jci_CategoriesView) {
            return;
        }
        self::$jci_CategoriesView = true;
    }

    public function initFields_CategoriesView(): this {
        return $this;
    }
    public function jinit_CategoriesView_1(dynamic $categoryInterface): this {
        $this->jinit_Object_0();
        $this->initFields_CategoriesView();
        $this->categoryInterface = $categoryInterface;
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $node = (new \org\allbinary\business\category\CategoryView())->jinit_CategoryView_1($this->categoryInterface)->toXmlNode_1($document);
        $childArray = $this->categoryInterface->getChildNodes_0()->toArray_0();
        $size = \JR::alen($childArray);
        $i = 0;
        for (; ($i < $size); $i = \JR::i32($i + 1)) {
            $childCategoryInterface = $childArray->a[$i];
            $childCategoryNode = (new \org\allbinary\business\category\CategoriesView())->jinit_CategoriesView_1($childCategoryInterface)->toXmlNode_1($document);
            $node->appendChild_1($childCategoryNode);
        }
        return $node;
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoriesView(): void {
    \org\allbinary\business\category\CategoriesView::jclinit();
}

