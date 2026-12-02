// Generated Code Do Not Modify
namespace admin\taghelpers;

class UpdateOrderHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_UpdateOrderHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.UpdateOrderHelper';
    public static dynamic $FACTORYNAME = 'UpdateOrderHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_UpdateOrderHelperFactory) {
            return;
        }
        self::$jci_UpdateOrderHelperFactory = true;
    }

    public function initFields_UpdateOrderHelperFactory(): this {
        return $this;
    }
    public function jinit_UpdateOrderHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UpdateOrderHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_UpdateOrderHelperFactory(): void {
    \admin\taghelpers\UpdateOrderHelperFactory::jclinit();
}

