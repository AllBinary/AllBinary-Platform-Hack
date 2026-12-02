// Generated Code Do Not Modify
namespace admin\taghelpers;

class PermissionItemsRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_PermissionItemsRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.PermissionItemsRequestHelper';
    public static dynamic $FACTORYNAME = 'PermissionItemsRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_PermissionItemsRequestHelperFactory) {
            return;
        }
        self::$jci_PermissionItemsRequestHelperFactory = true;
    }

    public function initFields_PermissionItemsRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_PermissionItemsRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PermissionItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_PermissionItemsRequestHelperFactory(): void {
    \admin\taghelpers\PermissionItemsRequestHelperFactory::jclinit();
}

