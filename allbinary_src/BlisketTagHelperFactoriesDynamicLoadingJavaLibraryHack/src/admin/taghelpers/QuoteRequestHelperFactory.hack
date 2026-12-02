// Generated Code Do Not Modify
namespace admin\taghelpers;

class QuoteRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_QuoteRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.QuoteRequestHelper';
    public static dynamic $FACTORYNAME = 'QuodeRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_QuoteRequestHelperFactory) {
            return;
        }
        self::$jci_QuoteRequestHelperFactory = true;
    }

    public function initFields_QuoteRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_QuoteRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_QuoteRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_QuoteRequestHelperFactory(): void {
    \admin\taghelpers\QuoteRequestHelperFactory::jclinit();
}

