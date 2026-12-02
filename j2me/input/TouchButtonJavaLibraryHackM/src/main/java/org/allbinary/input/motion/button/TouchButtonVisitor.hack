// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonVisitor extends \java\lang\Object_ {
    public static bool $jci_TouchButtonVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonVisitor) {
            return;
        }
        self::$jci_TouchButtonVisitor = true;
    }

    public function initFields_TouchButtonVisitor(): this {
        return $this;
    }

    public function jinit_TouchButtonVisitor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TouchButtonVisitor();
        return $this;
    }
    public function process_2(dynamic $touchButtonInput, dynamic $string): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonVisitor(): void {
    \org\allbinary\input\motion\button\TouchButtonVisitor::jclinit();
}

