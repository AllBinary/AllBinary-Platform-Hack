// Generated Code Do Not Modify
namespace admin\taghelpers;

class XmlOptionItemsHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_XmlOptionItemsHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.XmlOptionItemsHelper';
    public static dynamic $FACTORYNAME = 'XmlOptionHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_XmlOptionItemsHelperFactory) {
            return;
        }
        self::$jci_XmlOptionItemsHelperFactory = true;
    }

    public function initFields_XmlOptionItemsHelperFactory(): this {
        return $this;
    }
    public function jinit_XmlOptionItemsHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_XmlOptionItemsHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_XmlOptionItemsHelperFactory(): void {
    \admin\taghelpers\XmlOptionItemsHelperFactory::jclinit();
}

