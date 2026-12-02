// Generated Code Do Not Modify
namespace admin\taghelpers;

class LogHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_LogHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.LogHelper';
    public static dynamic $FACTORYNAME = 'LogelperFactory';

    public static function jclinit(): void {
        if (self::$jci_LogHelperFactory) {
            return;
        }
        self::$jci_LogHelperFactory = true;
    }

    public function initFields_LogHelperFactory(): this {
        return $this;
    }
    public function jinit_LogHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_LogHelperFactory(): void {
    \admin\taghelpers\LogHelperFactory::jclinit();
}

