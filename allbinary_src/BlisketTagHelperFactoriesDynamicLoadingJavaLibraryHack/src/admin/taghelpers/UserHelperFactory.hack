// Generated Code Do Not Modify
namespace admin\taghelpers;

class UserHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_UserHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.UserHelper';
    public static dynamic $FACTORYNAME = 'UserHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_UserHelperFactory) {
            return;
        }
        self::$jci_UserHelperFactory = true;
    }

    public function initFields_UserHelperFactory(): this {
        return $this;
    }
    public function jinit_UserHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_UserHelperFactory(): void {
    \admin\taghelpers\UserHelperFactory::jclinit();
}

