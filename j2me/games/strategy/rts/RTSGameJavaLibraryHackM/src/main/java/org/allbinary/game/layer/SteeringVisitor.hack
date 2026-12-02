// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class SteeringVisitor extends \org\allbinary\logic\util\visitor\Visitor {
    public dynamic $list = null;
    public static bool $jci_SteeringVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_SteeringVisitor) {
            return;
        }
        self::$jci_SteeringVisitor = true;
    }

    public function initFields_SteeringVisitor(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }

    public function jinit_SteeringVisitor_0(): this {
        $this->jinit_Visitor_0();
        $this->initFields_SteeringVisitor();
        return $this;
    }
    public function getList_0(): dynamic {
        return $this->list;
    }
}

<<__DynamicallyCallable>>
function jclinit_SteeringVisitor(): void {
    \org\allbinary\game\layer\SteeringVisitor::jclinit();
}

