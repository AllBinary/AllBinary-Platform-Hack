// Generated Code Do Not Modify
namespace admin\taghelpers;

class WorkFlowHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_WorkFlowHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.WorkFlowHelper';
    public static dynamic $FACTORYNAME = 'WorkFlowHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_WorkFlowHelperFactory) {
            return;
        }
        self::$jci_WorkFlowHelperFactory = true;
    }

    public function initFields_WorkFlowHelperFactory(): this {
        return $this;
    }
    public function jinit_WorkFlowHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WorkFlowHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkFlowHelperFactory(): void {
    \admin\taghelpers\WorkFlowHelperFactory::jclinit();
}

