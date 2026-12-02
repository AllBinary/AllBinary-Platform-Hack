// Generated Code Do Not Modify
namespace org\allbinary\util;

class ABCharacter extends \java\lang\Object_ {
    public static bool $jci_ABCharacter = false;

    public static function jclinit(): void {
        if (self::$jci_ABCharacter) {
            return;
        }
        self::$jci_ABCharacter = true;
    }

    public function initFields_ABCharacter(): this {
        return $this;
    }

    public function jinit_ABCharacter_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ABCharacter();
        return $this;
    }
    public static function toString_1(int $ch): dynamic {
        return \java\lang\Character::toString_1($ch);
    }
}

<<__DynamicallyCallable>>
function jclinit_ABCharacter(): void {
    \org\allbinary\util\ABCharacter::jclinit();
}

