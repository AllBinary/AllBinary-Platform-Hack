// Generated Code Do Not Modify
namespace org\allbinary\logic\java\anyType;

class ParamsUtil extends \java\lang\Object_ {
    public static bool $jci_ParamsUtil = false;

    public static function jclinit(): void {
        if (self::$jci_ParamsUtil) {
            return;
        }
        self::$jci_ParamsUtil = true;
    }

    public function initFields_ParamsUtil(): this {
        return $this;
    }
    public function jinit_ParamsUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ParamsUtil();
        return $this;
    }
    public static function viewParams_1(dynamic $params): dynamic {
        if (($params !== null)) {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $index = 0;
            for (; ($index < \JR::alen($params)); $index = \JR::i32($index + 1)) {
                $stringBuffer->append_1(' ');
                $stringBuffer->append_1($params->a[$index]->getName_0());
            }
            return $stringBuffer->toString_0();
        } else {
            return 'Params Null';
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ParamsUtil(): void {
    \org\allbinary\logic\java\anyType\ParamsUtil::jclinit();
}

