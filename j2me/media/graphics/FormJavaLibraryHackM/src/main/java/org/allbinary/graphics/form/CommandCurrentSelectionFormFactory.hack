// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class CommandCurrentSelectionFormFactory extends \java\lang\Object_ {
    public static bool $jci_CommandCurrentSelectionFormFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CommandCurrentSelectionFormFactory) {
            return;
        }
        self::$jci_CommandCurrentSelectionFormFactory = true;
    }

    public function initFields_CommandCurrentSelectionFormFactory(): this {
        return $this;
    }

    public function jinit_CommandCurrentSelectionFormFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CommandCurrentSelectionFormFactory();
        return $this;
    }
    public static function getInstance_8(dynamic $title, dynamic $items, dynamic $rectangle, dynamic $formType, int $border, bool $moveForSmallScreen, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): dynamic {
        if (\org\allbinary\game\configuration\feature\Features::getInstance_0()->isFeature_1(\org\allbinary\game\configuration\feature\TouchFeatureFactory::getInstance_0()->TOUCH_ENABLED)) {
            $scrollSelectionForm = (new \org\allbinary\graphics\form\CommandCurrentSelectionForm())->jinit_CommandCurrentSelectionForm_6($title, $items, $border, $moveForSmallScreen, $backgroundBasicColor, $foregroundBasicColor);
            $scrollSelectionForm->init_2($rectangle, $formType);
            return $scrollSelectionForm;
        } else {
            return \org\allbinary\graphics\form\ScrollSelectionFormNoneFactory::getInstance_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CommandCurrentSelectionFormFactory(): void {
    \org\allbinary\graphics\form\CommandCurrentSelectionFormFactory::jclinit();
}

