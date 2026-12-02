// Generated Code Do Not Modify
namespace taghelpers;

class StoreTagWorkFlowHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_StoreTagWorkFlowHelperFactory = false;
    public static dynamic $CLASSNAME = 'taghelpers.StoreTagWorkFlowHelper';
    public static dynamic $FACTORYNAME = 'taghelpers.StoreTagWorkFlowHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_StoreTagWorkFlowHelperFactory) {
            return;
        }
        self::$jci_StoreTagWorkFlowHelperFactory = true;
    }

    public function initFields_StoreTagWorkFlowHelperFactory(): this {
        return $this;
    }
    public function jinit_StoreTagWorkFlowHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreTagWorkFlowHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $propertiesHashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $propertiesHashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreTagWorkFlowHelperFactory(): void {
    \taghelpers\StoreTagWorkFlowHelperFactory::jclinit();
}

