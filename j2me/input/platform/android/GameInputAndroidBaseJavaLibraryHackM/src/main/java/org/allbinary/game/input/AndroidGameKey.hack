// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class AndroidGameKey extends \org\allbinary\game\input\Input {
    public static bool $jci_AndroidGameKey = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidGameKey) {
            return;
        }
        self::$jci_AndroidGameKey = true;
    }

    public function initFields_AndroidGameKey(): this {
        return $this;
    }
    public function jinit_AndroidGameKey_2(int $keyCode, dynamic $name): this {
        $this->jinit_Input_2($keyCode, $name);
        $this->initFields_AndroidGameKey();
        $inputFactory = \org\allbinary\game\input\InputFactory::getInstance_0();
        $inputFactory->inputIntegerArray->a[$this->getId_0()] = $this;
        return $this;
    }
    public function toString_0(): dynamic {
        return ('AndroidGameKey: ' . \JR::s(parent::toString_0()));
    }
    public static function getString_1(int $keyCode): dynamic {
        $input = \org\allbinary\game\input\InputFactory::getInstance_0()->getInstanceById_1($keyCode);
        if (($input !== null)) {
            return $input->getName_0();
        } else {
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AndroidGameKey(): void {
    \org\allbinary\game\input\AndroidGameKey::jclinit();
}

