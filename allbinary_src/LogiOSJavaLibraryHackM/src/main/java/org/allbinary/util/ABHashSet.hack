// Generated Code Do Not Modify
namespace org\allbinary\util;

class ABHashSet extends \java\util\HashSet {
    public static bool $jci_ABHashSet = false;

    public static function jclinit(): void {
        if (self::$jci_ABHashSet) {
            return;
        }
        self::$jci_ABHashSet = true;
    }

    public function initFields_ABHashSet(): this {
        return $this;
    }

    public function jinit_ABHashSet_0(): this {
        $this->jinit_HashSet_0();
        $this->initFields_ABHashSet();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ABHashSet(): void {
    \org\allbinary\util\ABHashSet::jclinit();
}

