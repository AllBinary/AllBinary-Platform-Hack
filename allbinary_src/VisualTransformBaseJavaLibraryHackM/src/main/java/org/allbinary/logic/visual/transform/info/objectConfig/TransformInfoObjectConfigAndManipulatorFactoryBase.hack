// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info\objectConfig;

class TransformInfoObjectConfigAndManipulatorFactoryBase extends \java\lang\Object_ implements \org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfigAndManipulatorFactoryInterface {
    public dynamic $commonStrings = null;
    public static bool $jci_TransformInfoObjectConfigAndManipulatorFactoryBase = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoObjectConfigAndManipulatorFactoryBase) {
            return;
        }
        self::$jci_TransformInfoObjectConfigAndManipulatorFactoryBase = true;
    }

    public function initFields_TransformInfoObjectConfigAndManipulatorFactoryBase(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_TransformInfoObjectConfigAndManipulatorFactoryBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfoObjectConfigAndManipulatorFactoryBase();
        return $this;
    }
    public function getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(dynamic $abeClientInformation, dynamic $transformInfoInterface, dynamic $objectConfigFileAbPath): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getInstance_2(dynamic $abeClientInformation, dynamic $transformInfoInterface): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document(dynamic $abeClientInformation, dynamic $transformInfoInterface, dynamic $document): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getInstance_3(dynamic $a1, dynamic $a2, dynamic $a3): dynamic {
        if ((\JR::isA($a1, 'AbeClientInformationInterface') || $a1 === null) && (\JR::isA($a2, 'TransformInfoInterface') || $a2 === null) && (\JR::isA($a3, 'AbPath') || $a3 === null)) {
            return $this->getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath($a1, $a2, $a3);
        }
        if ((\JR::isA($a1, 'AbeClientInformationInterface') || $a1 === null) && (\JR::isA($a2, 'TransformInfoInterface') || $a2 === null) && (\JR::isA($a3, 'Document') || $a3 === null)) {
            return $this->getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document($a1, $a2, $a3);
        }
        return $this->getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath($a1, $a2, $a3);
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoObjectConfigAndManipulatorFactoryBase(): void {
    \org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfigAndManipulatorFactoryBase::jclinit();
}

