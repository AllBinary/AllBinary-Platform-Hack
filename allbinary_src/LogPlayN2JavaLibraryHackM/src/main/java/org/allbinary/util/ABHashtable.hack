// Generated Code Do Not Modify
namespace org\allbinary\util;

class ABHashtable extends \java\util\Hashtable {
    public static bool $jci_ABHashtable = false;

    public static function jclinit(): void {
        if (self::$jci_ABHashtable) {
            return;
        }
        self::$jci_ABHashtable = true;
    }

    public function initFields_ABHashtable(): this {
        return $this;
    }
    public function jinit_ABHashtable_0(): this {
        $this->jinit_Hashtable_0();
        $this->initFields_ABHashtable();
        return $this;
    }
    public function size_0(): int {
        return parent::size_0();
    }
    public function isEmpty_0(): bool {
        return parent::isEmpty_0();
    }
    public function elements_0(): dynamic {
        return parent::elements_0();
    }
    public function contains_1(dynamic $value): bool {
        return parent::contains_1($value);
    }
    public function containsValue_1(dynamic $value): bool {
        return parent::containsValue_1($value);
    }
    public function containsKey_1(dynamic $key): bool {
        return parent::containsKey_1($key);
    }
    public function get_1(dynamic $key): dynamic {
        return parent::get_1($key);
    }
    public function clear_0(): void {
        parent::clear_0();
    }
    public function clone_0(): dynamic {
        return parent::clone_0();
    }
    public function toString_0(): dynamic {
        return parent::toString_0();
    }
    public function equals_1(dynamic $obj): bool {
        return parent::equals_1($obj);
    }
    public function hashCode_0(): int {
        return parent::hashCode_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ABHashtable(): void {
    \org\allbinary\util\ABHashtable::jclinit();
}

