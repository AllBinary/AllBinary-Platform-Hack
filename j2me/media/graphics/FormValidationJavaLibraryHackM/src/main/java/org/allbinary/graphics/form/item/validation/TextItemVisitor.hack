// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item\validation;

class TextItemVisitor extends \org\allbinary\logic\util\visitor\Visitor {
    public static bool $jci_TextItemVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_TextItemVisitor) {
            return;
        }
        self::$jci_TextItemVisitor = true;
    }

    public function initFields_TextItemVisitor(): this {
        return $this;
    }
    public function jinit_TextItemVisitor_0(): this {
        $this->jinit_Visitor_0();
        $this->initFields_TextItemVisitor();
        return $this;
    }
    public function visit_1(dynamic $anyType): dynamic {
        $value = $anyType;
        if ((\JS::length_0($value) < 2)) {
            return \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->TRUE;
        } else {
            return \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->FALSE;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TextItemVisitor(): void {
    \org\allbinary\graphics\form\item\validation\TextItemVisitor::jclinit();
}

