// Generated Code Do Not Modify
namespace admin\taghelpers;

class QuoteHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_QuoteHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.QuoteHelper';
    public static dynamic $FACTORYNAME = 'QuoteHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_QuoteHelperFactory) {
            return;
        }
        self::$jci_QuoteHelperFactory = true;
    }

    public function initFields_QuoteHelperFactory(): this {
        return $this;
    }
    public function jinit_QuoteHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_QuoteHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_QuoteHelperFactory(): void {
    \admin\taghelpers\QuoteHelperFactory::jclinit();
}

