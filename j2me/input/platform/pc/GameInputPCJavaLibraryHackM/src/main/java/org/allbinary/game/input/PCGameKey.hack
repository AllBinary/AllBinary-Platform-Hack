// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class PCGameKey extends \org\allbinary\game\input\Input {
    public static bool $jci_PCGameKey = false;

    public static function jclinit(): void {
        if (self::$jci_PCGameKey) {
            return;
        }
        self::$jci_PCGameKey = true;
    }

    public function initFields_PCGameKey(): this {
        return $this;
    }
    public function jinit_PCGameKey_2(int $keyCode, dynamic $name): this {
        $this->jinit_Input_2($keyCode, $name);
        $this->initFields_PCGameKey();
        $id = $this->getId_0();
        if (($id >= 0)) {
            \org\allbinary\game\input\InputFactory::getInstance_0()->add_2($id, $this);
        }
        return $this;
    }
    public function toString_0(): dynamic {
        return ('PCGameKey: ' . \JR::s(parent::toString_0()));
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
function jclinit_PCGameKey(): void {
    \org\allbinary\game\input\PCGameKey::jclinit();
}

