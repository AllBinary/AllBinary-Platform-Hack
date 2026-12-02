// Generated Code Do Not Modify
namespace admin\taghelpers;

class CategoryRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_CategoryRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.CategoryRequestHelper';
    public static dynamic $FACTORYNAME = 'CategoryRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_CategoryRequestHelperFactory) {
            return;
        }
        self::$jci_CategoryRequestHelperFactory = true;
    }

    public function initFields_CategoryRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_CategoryRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CategoryRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryRequestHelperFactory(): void {
    \admin\taghelpers\CategoryRequestHelperFactory::jclinit();
}

