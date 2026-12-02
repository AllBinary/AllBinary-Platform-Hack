// Generated Code Do Not Modify
namespace admin\taghelpers;

class XmlOptionItemsRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_XmlOptionItemsRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.XmlOptionItemsRequestHelper';
    public static dynamic $FACTORYNAME = 'XmlOptionHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_XmlOptionItemsRequestHelperFactory) {
            return;
        }
        self::$jci_XmlOptionItemsRequestHelperFactory = true;
    }

    public function initFields_XmlOptionItemsRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_XmlOptionItemsRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_XmlOptionItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_XmlOptionItemsRequestHelperFactory(): void {
    \admin\taghelpers\XmlOptionItemsRequestHelperFactory::jclinit();
}

