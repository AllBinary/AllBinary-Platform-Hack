// Generated Code Do Not Modify
namespace org\allbinary\logic\java\character;

class CharacterSet extends \java\lang\Object_ {
    public static bool $jci_CharacterSet = false;

    public static function jclinit(): void {
        if (self::$jci_CharacterSet) {
            return;
        }
        self::$jci_CharacterSet = true;
    }

    public function initFields_CharacterSet(): this {
        return $this;
    }
    public function jinit_CharacterSet_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CharacterSet();
        return $this;
    }
    public function toString_0(): dynamic {
        return 'Default Character Set: Empty Implementation';
    }
}

<<__DynamicallyCallable>>
function jclinit_CharacterSet(): void {
    \org\allbinary\logic\java\character\CharacterSet::jclinit();
}

