// Generated Code Do Not Modify
namespace admin\taghelpers;

class AdminConfigurationHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_AdminConfigurationHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.AdminConfigurationHelper';
    public static dynamic $FACTORYNAME = 'AdminConfigurationHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_AdminConfigurationHelperFactory) {
            return;
        }
        self::$jci_AdminConfigurationHelperFactory = true;
    }

    public function initFields_AdminConfigurationHelperFactory(): this {
        return $this;
    }
    public function jinit_AdminConfigurationHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AdminConfigurationHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_AdminConfigurationHelperFactory(): void {
    \admin\taghelpers\AdminConfigurationHelperFactory::jclinit();
}

