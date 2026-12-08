// Generated Code Do Not Modify
namespace org\allbinary\util;

class ABVector extends \java\util\Vector {
    public static bool $jci_ABVector = false;

    public static function jclinit(): void {
        if (self::$jci_ABVector) {
            return;
        }
        self::$jci_ABVector = true;
    }

    public function initFields_ABVector(): this {
        return $this;
    }

    public function jinit_ABVector_0(): this {
        $this->jinit_Vector_0();
        $this->initFields_ABVector();
        return $this;
    }
    public function ensureCapacity_1(int $minCapacity): void {
        parent::ensureCapacity_1($minCapacity);
    }
    public function capacity_0(): int {
        return parent::capacity_0();
    }
    public function size_0(): int {
        return parent::size_0();
    }
    public function isEmpty_0(): bool {
        return parent::isEmpty_0();
    }
    public function contains_1(dynamic $obj): bool {
        return parent::contains_1($obj);
    }
    public function indexOf_1(dynamic $obj): int {
        return parent::indexOf_1($obj);
    }
    public function lastIndexOf_1(dynamic $obj): int {
        return parent::lastIndexOf_1($obj);
    }
    public function elementAt_1(int $index): dynamic {
        return parent::elementAt_1($index);
    }
    public function firstElement_0(): dynamic {
        return parent::firstElement_0();
    }
    public function lastElement_0(): dynamic {
        return parent::lastElement_0();
    }
    public function setElementAt_2_E_int(dynamic $obj, int $index): void {
        parent::setElementAt_2($obj, $index);
    }
    public function removeElementAt_1(int $index): void {
        parent::removeElementAt_1($index);
    }
    public function addElement_1_E(dynamic $obj): void {
        parent::addElement_1($obj);
    }
    public function insertElementAt_2_E_int(dynamic $obj, int $index): void {
        parent::insertElementAt_2($obj, $index);
    }
    public function removeElement_1(dynamic $obj): bool {
        return parent::removeElement_1($obj);
    }
    public function removeAllElements_0(): void {
        parent::removeAllElements_0();
    }
    public function clone_0(): dynamic {
        return parent::clone_0();
    }
    public function toArray_0(): dynamic {
        return parent::toArray_0();
    }
    public function set_2(int $index, dynamic $element): dynamic {
        return parent::set_2($index, $element);
    }
    public function add_1(dynamic $element): bool {
        return parent::add_1($element);
    }
    public function remove_1_Any(dynamic $obj): bool {
        return parent::remove_1($obj);
    }
    public function add_2(int $index, dynamic $element): void {
        parent::add_2($index, $element);
    }
    public function remove_1_int(int $index): dynamic {
        return parent::remove_1($index);
    }
    public function clear_0(): void {
        parent::clear_0();
    }
    public function equals_1(dynamic $obj): bool {
        return parent::equals_1($obj);
    }
    public function hashCode_0(): int {
        return parent::hashCode_0();
    }
    public function toString_0(): dynamic {
        return parent::toString_0();
    }
    public function removeRange_2(int $fromIndex, int $toIndex): void {
        parent::removeRange_2($fromIndex, $toIndex);
    }
    public function setElementAt_2_Any_int(dynamic $a1, int $a2): void {
        (new \ReflectionMethod(parent::class, 'setElementAt_2'))->invoke($this, $a1, $a2);
    }
    public function setElementAt_2(dynamic $a1, int $a2): void {
        if (\JR::isInt($a2)) {
            $this->setElementAt_2_E_int($a1, $a2); return;
        }
        if (\JR::isInt($a2)) {
            $this->setElementAt_2_Any_int($a1, $a2); return;
        }
        $this->setElementAt_2_E_int($a1, $a2); return;
    }
    public function addElement_1_Any(dynamic $a1): void {
        (new \ReflectionMethod(parent::class, 'addElement_1'))->invoke($this, $a1);
    }
    public function addElement_1(dynamic $a1): void {
        $this->addElement_1_E($a1); return;
    }
    public function insertElementAt_2_Any_int(dynamic $a1, int $a2): void {
        (new \ReflectionMethod(parent::class, 'insertElementAt_2'))->invoke($this, $a1, $a2);
    }
    public function insertElementAt_2(dynamic $a1, int $a2): void {
        if (\JR::isInt($a2)) {
            $this->insertElementAt_2_E_int($a1, $a2); return;
        }
        if (\JR::isInt($a2)) {
            $this->insertElementAt_2_Any_int($a1, $a2); return;
        }
        $this->insertElementAt_2_E_int($a1, $a2); return;
    }
    public function remove_1(mixed $a1): dynamic {
        if (\JR::isInt($a1)) {
            return $this->remove_1_int(\JR::asInt($a1));
        }
        return $this->remove_1_Any(\JR::dyn($a1));
    }
}

<<__DynamicallyCallable>>
function jclinit_ABVector(): void {
    \org\allbinary\util\ABVector::jclinit();
}

