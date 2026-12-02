// Generated Code Do Not Modify
namespace org\allbinary\logic\util\visitor;

class Visitor extends \java\lang\Object_ implements \org\allbinary\logic\util\visitor\VisitorInterface {
    public dynamic $nullUtil = null;
    public static bool $jci_Visitor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_Visitor) {
            return;
        }
        self::$jci_Visitor = true;
        self::$instance = (new \org\allbinary\logic\util\visitor\Visitor())->jinit_Visitor_0();
    }

    public function initFields_Visitor(): this {
        $this->nullUtil = \org\allbinary\logic\NullUtil::getInstance_0();
        return $this;
    }

    public function jinit_Visitor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Visitor();
        return $this;
    }
    public function visit_1(dynamic $anyType): dynamic {
        return $this->nullUtil->NULL_OBJECT;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_Visitor(): void {
    \org\allbinary\logic\util\visitor\Visitor::jclinit();
}

