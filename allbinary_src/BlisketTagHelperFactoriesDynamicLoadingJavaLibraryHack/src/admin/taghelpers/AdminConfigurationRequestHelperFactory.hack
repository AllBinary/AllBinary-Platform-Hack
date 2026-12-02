// Generated Code Do Not Modify
namespace admin\taghelpers;

class AdminConfigurationRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_AdminConfigurationRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.AdminConfigurationRequestHelper';
    public static dynamic $FACTORYNAME = 'AdminConfigurationRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_AdminConfigurationRequestHelperFactory) {
            return;
        }
        self::$jci_AdminConfigurationRequestHelperFactory = true;
    }

    public function initFields_AdminConfigurationRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_AdminConfigurationRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AdminConfigurationRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_AdminConfigurationRequestHelperFactory(): void {
    \admin\taghelpers\AdminConfigurationRequestHelperFactory::jclinit();
}

