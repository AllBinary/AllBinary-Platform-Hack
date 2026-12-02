// Generated Code Do Not Modify
namespace admin\taghelpers;

class WorkFlowRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_WorkFlowRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.WorkFlowHelper';
    public static dynamic $FACTORYNAME = 'WorkFlowHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_WorkFlowRequestHelperFactory) {
            return;
        }
        self::$jci_WorkFlowRequestHelperFactory = true;
    }

    public function initFields_WorkFlowRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_WorkFlowRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WorkFlowRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkFlowRequestHelperFactory(): void {
    \admin\taghelpers\WorkFlowRequestHelperFactory::jclinit();
}

