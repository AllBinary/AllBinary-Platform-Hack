// Generated Code Do Not Modify
namespace org\allbinary\logic\java\anyType;

class InterfaceUtil extends \java\lang\Object_ {
    public static bool $jci_InterfaceUtil = false;

    public static function jclinit(): void {
        if (self::$jci_InterfaceUtil) {
            return;
        }
        self::$jci_InterfaceUtil = true;
    }

    public function initFields_InterfaceUtil(): this {
        return $this;
    }
    public function jinit_InterfaceUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InterfaceUtil();
        return $this;
    }
    public static function viewAll_2(dynamic $myClass, dynamic $lineBreak): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $interfaces = $myClass->getInterfaces_0();
        $stringBuffer->append_1($lineBreak);
        $stringBuffer->append_1('Interfaces: ');
        $stringBuffer->append_1($lineBreak);
        $index = 0;
        for (; ($index < \JR::alen($interfaces)); $index = \JR::i32($index + 1)) {
            $stringBuffer->append_1('Interface: ');
            $stringBuffer->append_1($interfaces->a[$index]->getName_0());
            $stringBuffer->append_1($lineBreak);
        }
        return $stringBuffer->toString_0();
    }
    public static function getClass_2(dynamic $interfaceName, dynamic $interfaces): dynamic {
        if (((($interfaceName !== null) && ($interfaces !== null)) && (\JR::alen($interfaces) > 0))) {
            $index = 0;
            for (; ($index < \JR::alen($interfaces)); $index = \JR::i32($index + 1)) {
                if ((\JS::indexOf_1($interfaces->a[$index]->getName_0(), $interfaceName) >= 0)) {
                    return $interfaces->a[$index];
                }
            }
        }
        return null;
    }
    public static function isImplemented_2_Class_Any(dynamic $clazz, dynamic $anyType): bool {
        $classes = \JR::getClass($anyType)->getInterfaces_0();
        $index = 0;
        for (; ($index < \JR::alen($classes)); $index = \JR::i32($index + 1)) {
            if ((\JS::compareTo_1($clazz->getName_0(), $classes->a[$index]->getName_0()) == 0)) {
                return true;
            }
        }
        return false;
    }
    public static function isImplemented_2_String_Any(dynamic $className, dynamic $anyType): bool {
        $classes = \JR::getClass($anyType)->getInterfaces_0();
        $index = 0;
        for (; ($index < \JR::alen($classes)); $index = \JR::i32($index + 1)) {
            if ((\JS::indexOf_1($classes->a[$index]->getName_0(), $className) == 0)) {
                return true;
            }
        }
        return false;
    }
    public static function isImplementedView_2(dynamic $clazz, dynamic $anyType): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $classes = \JR::getClass($anyType)->getInterfaces_0();
        $stringBuffer->append_1("isImplementedView: \n");
        $index = 0;
        for (; ($index < \JR::alen($classes)); $index = \JR::i32($index + 1)) {
            $stringBuffer->append_1($clazz->getName_0());
            $stringBuffer->append_1(' should be = ');
            $stringBuffer->append_1($classes->a[$index]->getName_0());
            $stringBuffer->append_1($classes->a[$index]->getName_0());
            $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE);
        }
        return $stringBuffer->toString_0();
    }
    public static function isImplemented_2(dynamic $a1, dynamic $a2): bool {
        if ((\JR::isStr($a1) || $a1 === null)) {
            return self::isImplemented_2_String_Any($a1, $a2);
        }
        if ((\JR::isA($a1, 'Class') || $a1 === null)) {
            return self::isImplemented_2_Class_Any($a1, $a2);
        }
        return self::isImplemented_2_String_Any($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_InterfaceUtil(): void {
    \org\allbinary\logic\java\anyType\InterfaceUtil::jclinit();
}

