// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info;

class TransformInfoHttpStoreFactory extends \java\lang\Object_ implements \org\allbinary\logic\visual\transform\info\TransformInfoFactoryInterface {
    public static bool $jci_TransformInfoHttpStoreFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoHttpStoreFactory) {
            return;
        }
        self::$jci_TransformInfoHttpStoreFactory = true;
        self::$instance = (new \org\allbinary\logic\visual\transform\info\TransformInfoHttpStoreFactory())->jinit_TransformInfoHttpStoreFactory_0();
    }

    public function initFields_TransformInfoHttpStoreFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TransformInfoHttpStoreFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfoHttpStoreFactory();
        return $this;
    }
    public function getInstance_3(dynamic $databaseHashMap, dynamic $propertiesHashMap, dynamic $pageContext): dynamic {
        return (new \org\allbinary\logic\visual\transform\info\TransformInfoHttpStore())->jinit_TransformInfoHttpStore_3($databaseHashMap, $propertiesHashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoHttpStoreFactory(): void {
    \org\allbinary\logic\visual\transform\info\TransformInfoHttpStoreFactory::jclinit();
}

