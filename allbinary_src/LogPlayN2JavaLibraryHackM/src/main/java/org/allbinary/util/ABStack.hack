// Generated Code Do Not Modify
namespace org\allbinary\util;

class ABStack extends \java\util\Stack {
    public static bool $jci_ABStack = false;

    public static function jclinit(): void {
        if (self::$jci_ABStack) {
            return;
        }
        self::$jci_ABStack = true;
    }

    public function initFields_ABStack(): this {
        return $this;
    }

    public function jinit_ABStack_0(): this {
        $this->jinit_Stack_0();
        $this->initFields_ABStack();
        return $this;
    }
    public function push_1_E(dynamic $item): dynamic {
        return parent::push_1($item);
    }
    public function pop_0(): dynamic {
        return parent::pop_0();
    }
    public function peek_0(): dynamic {
        return parent::peek_0();
    }
    public function empty_0(): bool {
        return parent::empty_0();
    }
    public function search_1(dynamic $obj): int {
        return parent::search_1($obj);
    }
    public function removeElement_1(dynamic $obj): bool {
        return parent::removeElement_1($obj);
    }
    public function push_1_Any(dynamic $a1): dynamic {
        return \JR::dyn((new \ReflectionMethod(parent::class, 'push_1'))->invoke($this, $a1));
    }
    public function push_1(dynamic $a1): dynamic {
        return $this->push_1_E($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_ABStack(): void {
    \org\allbinary\util\ABStack::jclinit();
}

