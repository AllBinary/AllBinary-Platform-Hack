// Generated Code Do Not Modify
namespace admin\tags;

class WorkFlowTag extends \admin\tags\TableTag {
    public static bool $jci_WorkFlowTag = false;

    public static function jclinit(): void {
        if (self::$jci_WorkFlowTag) {
            return;
        }
        self::$jci_WorkFlowTag = true;
    }

    public function initFields_WorkFlowTag(): this {
        return $this;
    }
    public function jinit_WorkFlowTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_WorkFlowTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\WorkFlowHelperFactory())->jinit_WorkFlowHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\WorkFlowHelperFactory())->jinit_WorkFlowHelperFactory_0());
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkFlowTag(): void {
    \admin\tags\WorkFlowTag::jclinit();
}

