// Generated Code Do Not Modify
namespace org\allbinary\business\category;

class CategoryComponent extends \org\allbinary\business\category\CategoryView implements \org\allbinary\logic\visual\transform\TransformInterface {
    public int $NO_TYPE = 0;
    public static bool $jci_CategoryComponent = false;

    public static function jclinit(): void {
        if (self::$jci_CategoryComponent) {
            return;
        }
        self::$jci_CategoryComponent = true;
    }

    public function initFields_CategoryComponent(): this {
        $this->NO_TYPE = 0;
        return $this;
    }
    public function jinit_CategoryComponent_1(dynamic $categoryInterface): this {
        $this->jinit_CategoryView_1($categoryInterface);
        $this->initFields_CategoryComponent();
        return $this;
    }
    public function getTypeId_0(): int {
        return $this->NO_TYPE;
    }
    public function getTransformDocumentInterface_0(): dynamic {
        return null;
    }
    public function getTransformInfoInterface_0(): dynamic {
        return null;
    }
    public function setTransformDocumentInterface_1(dynamic $viewDocumentInterface): void {
    }
    public function toXmlDoc_0(): dynamic {
        $document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_0();
        $document->appendChild_1((new \org\allbinary\business\category\CategoryView())->jinit_CategoryView_1($this->getCategoryInterface_0())->toXmlNode_1($document));
        return $document;
    }
    public function view_0(): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryComponent(): void {
    \org\allbinary\business\category\CategoryComponent::jclinit();
}

