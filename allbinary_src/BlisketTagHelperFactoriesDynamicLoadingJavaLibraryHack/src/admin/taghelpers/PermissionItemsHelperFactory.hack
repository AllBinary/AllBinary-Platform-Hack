// Generated Code Do Not Modify
namespace admin\taghelpers;

class PermissionItemsHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_PermissionItemsHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.PermissionItemsHelper';
    public static dynamic $FACTORYNAME = 'PermissionItemsHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_PermissionItemsHelperFactory) {
            return;
        }
        self::$jci_PermissionItemsHelperFactory = true;
    }

    public function initFields_PermissionItemsHelperFactory(): this {
        return $this;
    }
    public function jinit_PermissionItemsHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PermissionItemsHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_PermissionItemsHelperFactory(): void {
    \admin\taghelpers\PermissionItemsHelperFactory::jclinit();
}

