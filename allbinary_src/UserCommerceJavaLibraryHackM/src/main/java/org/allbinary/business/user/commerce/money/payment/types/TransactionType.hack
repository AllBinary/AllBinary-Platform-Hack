// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\types;

class TransactionType extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_TransactionType = false;

    public static function jclinit(): void {
        if (self::$jci_TransactionType) {
            return;
        }
        self::$jci_TransactionType = true;
    }

    public function initFields_TransactionType(): this {
        return $this;
    }
    public function jinit_TransactionType_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_TransactionType();
        $this->name = $name;
        return $this;
    }
    public function isEqual_1(dynamic $transactionType): bool {
        if ((\JS::compareTo_1($this->toString_0(), $transactionType->toString_0()) == 0)) {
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
function jclinit_TransactionType(): void {
    \org\allbinary\business\user\commerce\money\payment\types\TransactionType::jclinit();
}

