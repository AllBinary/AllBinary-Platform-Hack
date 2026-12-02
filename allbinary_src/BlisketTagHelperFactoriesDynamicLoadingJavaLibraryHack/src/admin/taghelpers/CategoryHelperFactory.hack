// Generated Code Do Not Modify
namespace admin\taghelpers;

class CategoryHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_CategoryHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.CategoryHelper';
    public static dynamic $FACTORYNAME = 'CategoryHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_CategoryHelperFactory) {
            return;
        }
        self::$jci_CategoryHelperFactory = true;
    }

    public function initFields_CategoryHelperFactory(): this {
        return $this;
    }
    public function jinit_CategoryHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CategoryHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryHelperFactory(): void {
    \admin\taghelpers\CategoryHelperFactory::jclinit();
}

