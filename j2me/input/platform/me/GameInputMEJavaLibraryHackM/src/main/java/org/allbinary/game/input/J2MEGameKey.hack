// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class J2MEGameKey extends \org\allbinary\game\input\Input {
    public static bool $jci_J2MEGameKey = false;

    public static function jclinit(): void {
        if (self::$jci_J2MEGameKey) {
            return;
        }
        self::$jci_J2MEGameKey = true;
    }

    public function initFields_J2MEGameKey(): this {
        return $this;
    }
    public function jinit_J2MEGameKey_2(int $key, dynamic $keyName): this {
        $this->jinit_Input_2($key, $keyName);
        $this->initFields_J2MEGameKey();
        $id = $this->getId_0();
        if (($id >= 0)) {
            $inputFactory = \org\allbinary\game\input\InputFactory::getInstance_0();
            $inputFactory->add_2($id, $this);
        }
        return $this;
    }
    public function toString_0(): dynamic {
        return (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('J2MEGameKey: ')->append_1(parent::toString_0())->toString_0();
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
function jclinit_J2MEGameKey(): void {
    \org\allbinary\game\input\J2MEGameKey::jclinit();
}

