// Generated Code Do Not Modify
namespace taghelpers\transform\info;

class TransformInfoRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_TransformInfoRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'taghelpers.transform.info.TransformInfoRequestHelper';
    public static dynamic $FACTORYNAME = 'TransformInfoRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_TransformInfoRequestHelperFactory) {
            return;
        }
        self::$jci_TransformInfoRequestHelperFactory = true;
    }

    public function initFields_TransformInfoRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_TransformInfoRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfoRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoRequestHelperFactory(): void {
    \taghelpers\transform\info\TransformInfoRequestHelperFactory::jclinit();
}

