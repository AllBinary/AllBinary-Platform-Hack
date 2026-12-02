// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasicOptionItemsHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_BasicOptionItemsHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.BasicOptionItemsHelper';
    public static dynamic $FACTORYNAME = 'BasicOptionItemsHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_BasicOptionItemsHelperFactory) {
            return;
        }
        self::$jci_BasicOptionItemsHelperFactory = true;
    }

    public function initFields_BasicOptionItemsHelperFactory(): this {
        return $this;
    }
    public function jinit_BasicOptionItemsHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicOptionItemsHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicOptionItemsHelperFactory(): void {
    \admin\taghelpers\BasicOptionItemsHelperFactory::jclinit();
}

