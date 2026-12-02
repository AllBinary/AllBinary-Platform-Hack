// Generated Code Do Not Modify
namespace org\allbinary\business\category;

class CategoryData extends \java\lang\Object_ {
    public dynamic $PARENT = null;
    public dynamic $NAME = null;
    public dynamic $PATH = null;
    public dynamic $LABEL = null;
    public dynamic $VIEW = null;
    public dynamic $LEVEL = null;
    public dynamic $REQUEST = null;
    public dynamic $ROOTCATEGORY = null;
    public dynamic $UNCRYPTED_EXTENSION = null;
    public dynamic $ENCRYPTED_EXTENSION = null;
    public static bool $jci_CategoryData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CategoryData) {
            return;
        }
        self::$jci_CategoryData = true;
        self::$instance = (new \org\allbinary\business\category\CategoryData())->jinit_CategoryData_0();
    }

    public function initFields_CategoryData(): this {
        $this->PARENT = 'CATEGORY_PARENT';
        $this->NAME = 'CATEGORY_NAME';
        $this->PATH = 'CATEGORY_PATH';
        $this->LABEL = 'CATEGORY_LABEL';
        $this->VIEW = 'CATEGORY_VIEW_CATEGORY';
        $this->LEVEL = 'CATEGORY_LEVEL';
        $this->REQUEST = 'request';
        $this->ROOTCATEGORY = 'Category';
        $this->UNCRYPTED_EXTENSION = \org\allbinary\logic\io\file\CommonDataFileStrings::getInstance_0()->UNCRYPTED_EXTENSION;
        $this->ENCRYPTED_EXTENSION = \org\allbinary\logic\io\file\CommonDataFileStrings::getInstance_0()->ENCRYPTED_EXTENSION;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_CategoryData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CategoryData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryData(): void {
    \org\allbinary\business\category\CategoryData::jclinit();
}

