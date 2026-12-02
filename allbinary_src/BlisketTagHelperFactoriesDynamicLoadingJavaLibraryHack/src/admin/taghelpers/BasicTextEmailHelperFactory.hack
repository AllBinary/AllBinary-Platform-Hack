// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasicTextEmailHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_BasicTextEmailHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.BasicTextEmailHelper';
    public static dynamic $FACTORYNAME = 'BasicTextEmailHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_BasicTextEmailHelperFactory) {
            return;
        }
        self::$jci_BasicTextEmailHelperFactory = true;
    }

    public function initFields_BasicTextEmailHelperFactory(): this {
        return $this;
    }
    public function jinit_BasicTextEmailHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicTextEmailHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicTextEmailHelperFactory(): void {
    \admin\taghelpers\BasicTextEmailHelperFactory::jclinit();
}

