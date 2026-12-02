// Generated Code Do Not Modify
namespace taghelpers;

class ValidatedViewHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_ValidatedViewHelperFactory = false;
    public static dynamic $CLASSNAME = 'taghelpers.ValidationViewHelper';
    public static dynamic $FACTORYNAME = 'taghelpers.ValidationViewHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_ValidatedViewHelperFactory) {
            return;
        }
        self::$jci_ValidatedViewHelperFactory = true;
    }

    public function initFields_ValidatedViewHelperFactory(): this {
        return $this;
    }
    public function jinit_ValidatedViewHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ValidatedViewHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_ValidatedViewHelperFactory(): void {
    \taghelpers\ValidatedViewHelperFactory::jclinit();
}

