// Generated Code Do Not Modify
namespace admin\taghelpers;

class StaticPagesRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_StaticPagesRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.StaticPagesRequestHelper';
    public static dynamic $FACTORYNAME = 'StaticPagesRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_StaticPagesRequestHelperFactory) {
            return;
        }
        self::$jci_StaticPagesRequestHelperFactory = true;
    }

    public function initFields_StaticPagesRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_StaticPagesRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StaticPagesRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_StaticPagesRequestHelperFactory(): void {
    \admin\taghelpers\StaticPagesRequestHelperFactory::jclinit();
}

