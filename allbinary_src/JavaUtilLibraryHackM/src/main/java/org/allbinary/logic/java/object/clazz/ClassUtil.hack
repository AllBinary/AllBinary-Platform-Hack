// Generated Code Do Not Modify
namespace org\allbinary\logic\java\anyType\clazz;

class ClassUtil extends \java\lang\Object_ {
    public static bool $jci_ClassUtil = false;

    public static function jclinit(): void {
        if (self::$jci_ClassUtil) {
            return;
        }
        self::$jci_ClassUtil = true;
    }

    public function initFields_ClassUtil(): this {
        return $this;
    }
    public function jinit_ClassUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ClassUtil();
        return $this;
    }
    public static function viewAll_2_Any_String(dynamic $anyType, dynamic $lineBreak): dynamic {
        if (($anyType !== null)) {
            return \org\allbinary\logic\java\anyType\clazz\ClassUtil::viewAll_2(\JR::getClass($anyType), $lineBreak);
        } else {
            return 'Object Null';
        }
    }
    public static function viewAll_2_Class_String(dynamic $myClass, dynamic $lineBreak): dynamic {
        if (($myClass !== null)) {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $classes = $myClass->getClasses_0();
            $stringBuffer->append_1($lineBreak);
            $stringBuffer->append_1('Class: ');
            $stringBuffer->append_1($myClass->getName_0());
            $stringBuffer->append_1(' uses ');
            $stringBuffer->appendint_1(\JR::alen($classes));
            $stringBuffer->append_1(' other classes');
            $stringBuffer->append_1($lineBreak);
            $stringBuffer->append_1($lineBreak);
            $stringBuffer->append_1('Classes: ');
            $stringBuffer->append_1($lineBreak);
            $index = 0;
            for (; ($index < \JR::alen($classes)); $index = \JR::i32($index + 1)) {
                $stringBuffer->append_1('Class: ');
                $stringBuffer->append_1($classes->a[$index]->getName_0());
                $stringBuffer->append_1($lineBreak);
            }
            $stringBuffer->append_1(\org\allbinary\logic\java\anyType\InterfaceUtil::viewAll_2($myClass, $lineBreak));
            $stringBuffer->append_1($lineBreak);
            $stringBuffer->append_1(\org\allbinary\logic\java\anyType\ConstructorUtil::viewAll_2($myClass, $lineBreak));
            $stringBuffer->append_1($lineBreak);
            $stringBuffer->append_1(\org\allbinary\logic\java\anyType\MethodUtil::viewAll_2($myClass, $lineBreak));
            return $stringBuffer->toString_0();
        } else {
            return 'Class Null';
        }
    }
    public static function viewAll_2(dynamic $a1, dynamic $a2): dynamic {
        if ((\JR::isA($a1, 'Class') || $a1 === null) && (\JR::isStr($a2) || $a2 === null)) {
            return self::viewAll_2_Class_String($a1, $a2);
        }
        if ((\JR::isStr($a2) || $a2 === null)) {
            return self::viewAll_2_Any_String($a1, $a2);
        }
        return self::viewAll_2_Class_String($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_ClassUtil(): void {
    \org\allbinary\logic\java\anyType\clazz\ClassUtil::jclinit();
}

