// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\types;

class TenderType extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_TenderType = false;

    public static function jclinit(): void {
        if (self::$jci_TenderType) {
            return;
        }
        self::$jci_TenderType = true;
    }

    public function initFields_TenderType(): this {
        return $this;
    }
    public function jinit_TenderType_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_TenderType();
        $this->name = $name;
        return $this;
    }
    public function isEqual_1(dynamic $tenderType): bool {
        if ((\JS::compareTo_1($this->toString_0(), $tenderType->toString_0()) == 0)) {
            return true;
        } else {
            return false;
        }
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_TenderType(): void {
    \org\allbinary\business\user\commerce\money\payment\types\TenderType::jclinit();
}

