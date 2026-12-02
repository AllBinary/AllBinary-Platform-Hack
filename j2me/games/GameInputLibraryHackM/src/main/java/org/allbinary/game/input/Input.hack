// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class Input extends \java\lang\Object_ {
    public int $id = 0;
    public dynamic $name = null;
    public static bool $jci_Input = false;

    public static function jclinit(): void {
        if (self::$jci_Input) {
            return;
        }
        self::$jci_Input = true;
    }

    public function initFields_Input(): this {
        $this->name = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        return $this;
    }
    public function jinit_Input_2(int $id, dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_Input();
        $this->setId_1($id);
        $this->setName_1($name);
        return $this;
    }
    public function getId_0(): int {
        return $this->id;
    }
    public function setId_1(int $key): void {
        $this->id = $key;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function setName_1(dynamic $keyName): void {
        $this->name = $keyName;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('Name: ');
        $stringBuffer->append_1($this->getName_0());
        $stringBuffer->append_1(' Id: ');
        $stringBuffer->appendint_1($this->getId_0());
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_Input(): void {
    \org\allbinary\game\input\Input::jclinit();
}

