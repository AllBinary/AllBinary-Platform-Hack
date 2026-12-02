// Generated Code Do Not Modify
namespace org\allbinary\logic\java\anyType;

class ConstructorUtil extends \java\lang\Object_ {
    public static bool $jci_ConstructorUtil = false;

    public static function jclinit(): void {
        if (self::$jci_ConstructorUtil) {
            return;
        }
        self::$jci_ConstructorUtil = true;
    }

    public function initFields_ConstructorUtil(): this {
        return $this;
    }
    public function jinit_ConstructorUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ConstructorUtil();
        return $this;
    }
    public static function viewAll_2(dynamic $myClass, dynamic $lineBreak): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $constructor = $myClass->getConstructors_0();
        $stringBuffer->append_1('Constructors: ');
        $stringBuffer->append_1($lineBreak);
        $index = 0;
        for (; ($index < \JR::alen($constructor)); $index = \JR::i32($index + 1)) {
            $stringBuffer->append_1(\org\allbinary\logic\java\anyType\ConstructorUtil::view_2($constructor->a[$index], $lineBreak));
        }
        return $stringBuffer->toString_0();
    }
    public static function view_2(dynamic $constructor, dynamic $lineBreak): dynamic {
        if (($constructor !== null)) {
            $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1(\JA::getName_0($constructor));
            $classes = \JA::getParameterTypes_0($constructor);
            $index = 0;
            for (; ($index < \JR::alen($classes)); $index = \JR::i32($index + 1)) {
                $stringBuffer->append_1($commonSeps->SPACE);
                $stringBuffer->append_1($classes->a[$index]->getName_0());
                $stringBuffer->append_1($commonSeps->COLON);
                $stringBuffer->appendint_1($index);
            }
            $stringBuffer->append_1($lineBreak);
            return $stringBuffer->toString_0();
        } else {
            return 'Constructor Null';
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ConstructorUtil(): void {
    \org\allbinary\logic\java\anyType\ConstructorUtil::jclinit();
}

