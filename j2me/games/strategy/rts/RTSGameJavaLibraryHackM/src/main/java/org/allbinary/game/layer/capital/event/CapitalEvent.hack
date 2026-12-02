// Generated Code Do Not Modify
namespace org\allbinary\game\layer\capital\event;

class CapitalEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public int $value = 0;
    public static bool $jci_CapitalEvent = false;

    public static function jclinit(): void {
        if (self::$jci_CapitalEvent) {
            return;
        }
        self::$jci_CapitalEvent = true;
    }

    public function initFields_CapitalEvent(): this {
        return $this;
    }
    public function jinit_CapitalEvent_1(dynamic $anyType): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_CapitalEvent();
        return $this;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1("CapitalEvent: Value: \n");
        $stringBuffer->appendint_1($this->getValue_0());
        return $stringBuffer->toString_0();
    }
    public function getValue_0(): int {
        return $this->value;
    }
    public function setValue_1(int $value): void {
        $this->value = $value;
    }
}

<<__DynamicallyCallable>>
function jclinit_CapitalEvent(): void {
    \org\allbinary\game\layer\capital\event\CapitalEvent::jclinit();
}

