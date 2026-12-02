// Generated Code Do Not Modify
namespace admin\taghelpers;

class InitHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_InitHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.InitHelper';
    public static dynamic $FACTORYNAME = 'InitHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_InitHelperFactory) {
            return;
        }
        self::$jci_InitHelperFactory = true;
    }

    public function initFields_InitHelperFactory(): this {
        return $this;
    }
    public function jinit_InitHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InitHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_InitHelperFactory(): void {
    \admin\taghelpers\InitHelperFactory::jclinit();
}

