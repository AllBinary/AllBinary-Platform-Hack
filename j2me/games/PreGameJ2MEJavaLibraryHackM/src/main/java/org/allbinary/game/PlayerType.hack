// Generated Code Do Not Modify
namespace org\allbinary\game;

class PlayerType extends \java\lang\Object_ {
    public int $id = 0;
    public dynamic $name = null;
    public static bool $jci_PlayerType = false;

    public static function jclinit(): void {
        if (self::$jci_PlayerType) {
            return;
        }
        self::$jci_PlayerType = true;
    }

    public function initFields_PlayerType(): this {
        $this->name = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        return $this;
    }
    public function jinit_PlayerType_2(dynamic $name, int $value): this {
        $this->jinit_Object_0();
        $this->initFields_PlayerType();
        $this->name = $name;
        $this->id = $value;
        return $this;
    }
    public function getId_0(): int {
        return $this->id;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function toString_0(): dynamic {
        return $this->getName_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_PlayerType(): void {
    \org\allbinary\game\PlayerType::jclinit();
}

