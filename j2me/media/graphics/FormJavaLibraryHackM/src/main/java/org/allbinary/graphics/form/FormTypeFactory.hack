// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class FormTypeFactory extends \java\lang\Object_ {
    public dynamic $UNK = null;
    public dynamic $NULL_FORM_TYPE = null;
    public dynamic $TEMP_HORIZONTAL_FORM = null;
    public dynamic $HORIZONTAL_FORM = null;
    public dynamic $VERTICAL_CENTER_FORM = null;
    public static bool $jci_FormTypeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FormTypeFactory) {
            return;
        }
        self::$jci_FormTypeFactory = true;
        self::$instance = (new \org\allbinary\graphics\form\FormTypeFactory())->jinit_FormTypeFactory_0();
    }

    public function initFields_FormTypeFactory(): this {
        $this->UNK = 'Unknown FormType';
        $this->NULL_FORM_TYPE = (new \org\allbinary\graphics\form\FormType())->jinit_FormType_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING);
        $this->TEMP_HORIZONTAL_FORM = (new \org\allbinary\graphics\form\FormType())->jinit_FormType_1('TempHorizontal');
        $this->HORIZONTAL_FORM = (new \org\allbinary\graphics\form\FormType())->jinit_FormType_1('Horizontal');
        $this->VERTICAL_CENTER_FORM = (new \org\allbinary\graphics\form\FormType())->jinit_FormType_1('Vertical');
        return $this;
    }

    public function jinit_FormTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FormTypeFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getFormType_0(): dynamic {
        $displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $formType = \JR::nul();
        if ($displayInfo->isPortrait_0()) {
            $formType = $this->VERTICAL_CENTER_FORM;
        } else {
            $formType = $this->HORIZONTAL_FORM;
        }
        return $formType;
    }
}

<<__DynamicallyCallable>>
function jclinit_FormTypeFactory(): void {
    \org\allbinary\graphics\form\FormTypeFactory::jclinit();
}

