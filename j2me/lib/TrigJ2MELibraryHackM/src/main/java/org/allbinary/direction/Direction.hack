// Generated Code Do Not Modify
namespace org\allbinary\direction;

class Direction extends \java\lang\Object_ {
    public dynamic $name = null;
    public dynamic $otherName = null;
    public int $value = 0;
    public int $frameFactor = 0;
    public static bool $jci_Direction = false;
    public static dynamic $directionArray = null;

    public static function jclinit(): void {
        if (self::$jci_Direction) {
            return;
        }
        self::$jci_Direction = true;
        self::$directionArray = \JR::newArray(13, null);
    }

    public function initFields_Direction(): this {
        return $this;
    }
    public function jinit_Direction_4(dynamic $name, dynamic $otherName, int $value, int $frameFactor): this {
        $this->jinit_Object_0();
        $this->initFields_Direction();
        $this->name = $name;
        $this->otherName = $otherName;
        $this->value = $value;
        $this->frameFactor = $frameFactor;
        self::$directionArray->a[$value] = $this;
        return $this;
    }
    public static function getInstance_1(int $direction): dynamic {
        return self::$directionArray->a[$direction];
    }
    public function getValue_0(): int {
        return $this->value;
    }
    public function getFrameFactor_0(): int {
        return $this->frameFactor;
    }
    public function getOtherName_0(): dynamic {
        return $this->otherName;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('Direction: ');
        $stringBuffer->append_1($this->getName_0());
        $stringBuffer->append_1(' Or: ');
        $stringBuffer->append_1($this->getOtherName_0());
        $stringBuffer->append_1(' Value: ');
        $stringBuffer->appendint_1($this->value);
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_Direction(): void {
    \org\allbinary\direction\Direction::jclinit();
}

