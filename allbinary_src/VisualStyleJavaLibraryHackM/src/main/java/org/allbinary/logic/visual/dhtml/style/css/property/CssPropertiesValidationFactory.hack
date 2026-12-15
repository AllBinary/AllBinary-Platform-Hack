// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\style\css\property;

class CssPropertiesValidationFactory extends \java\lang\Object_ {
    public static bool $jci_CssPropertiesValidationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CssPropertiesValidationFactory) {
            return;
        }
        self::$jci_CssPropertiesValidationFactory = true;
    }

    public function initFields_CssPropertiesValidationFactory(): this {
        return $this;
    }
    public function jinit_CssPropertiesValidationFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CssPropertiesValidationFactory();
        return $this;
    }
    public static function getInstance_1_NodeList(dynamic $nodeList): dynamic {
        $propertiesVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $index = 0;
        for (; ($index < $nodeList->getLength_0()); $index = \JR::i32($index + 1)) {
            $node = $nodeList->item_1($index);
            if ((\JV::compareTo_1($node->getNodeName_0(), \org\allbinary\logic\visual\dhtml\style\css\property\CssPropertyData::getInstance_0()->NAME) == 0)) {
                $cssPropertyValidationInterface = \org\allbinary\logic\visual\dhtml\style\css\property\CssPropertyValidationFactory::getInstance_1($node);
                $propertiesVector->add_1($cssPropertyValidationInterface);
            }
        }
        return $propertiesVector;
    }
    public static function getInstance_1_HashMap(dynamic $hashMap): dynamic {
        $styles = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $styles;
    }
    public static function getInstance_1(dynamic $a1): dynamic {
        if ((\JR::isA($a1, 'NodeList') || $a1 === null)) {
            return self::getInstance_1_NodeList($a1);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null)) {
            return self::getInstance_1_HashMap($a1);
        }
        return self::getInstance_1_NodeList($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_CssPropertiesValidationFactory(): void {
    \org\allbinary\logic\visual\dhtml\style\css\property\CssPropertiesValidationFactory::jclinit();
}

