// Generated Code Do Not Modify
namespace admin\taghelpers;

class StaticPagesHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_StaticPagesHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.StaticPagesHelper';
    public static dynamic $FACTORYNAME = 'StaticPagesHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_StaticPagesHelperFactory) {
            return;
        }
        self::$jci_StaticPagesHelperFactory = true;
    }

    public function initFields_StaticPagesHelperFactory(): this {
        return $this;
    }
    public function jinit_StaticPagesHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StaticPagesHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_StaticPagesHelperFactory(): void {
    \admin\taghelpers\StaticPagesHelperFactory::jclinit();
}

