// Generated Code Do Not Modify
namespace taghelpers\transform\info;

class TransformInfoHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_TransformInfoHelperFactory = false;
    public static dynamic $CLASSNAME = 'taghelpers.transform.info.TransformInfoHelper';
    public static dynamic $FACTORYNAME = 'TransformInfoHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_TransformInfoHelperFactory) {
            return;
        }
        self::$jci_TransformInfoHelperFactory = true;
    }

    public function initFields_TransformInfoHelperFactory(): this {
        return $this;
    }
    public function jinit_TransformInfoHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfoHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoHelperFactory(): void {
    \taghelpers\transform\info\TransformInfoHelperFactory::jclinit();
}

