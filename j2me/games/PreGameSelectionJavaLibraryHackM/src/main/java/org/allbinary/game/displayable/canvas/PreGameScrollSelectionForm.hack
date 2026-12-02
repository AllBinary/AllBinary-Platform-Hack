// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class PreGameScrollSelectionForm extends \org\allbinary\graphics\form\ScrollCurrentSelectionForm {
    public static bool $jci_PreGameScrollSelectionForm = false;

    public static function jclinit(): void {
        if (self::$jci_PreGameScrollSelectionForm) {
            return;
        }
        self::$jci_PreGameScrollSelectionForm = true;
    }

    public function initFields_PreGameScrollSelectionForm(): this {
        return $this;
    }
    public function jinit_PreGameScrollSelectionForm_5(dynamic $title, dynamic $items, dynamic $formPaintableFactory, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_ScrollCurrentSelectionForm_8($title, $items, $formPaintableFactory, 0, 3, false, $backgroundBasicColor, $foregroundBasicColor);
        $this->initFields_PreGameScrollSelectionForm();
        return $this;
    }
    public function init_1(dynamic $rectangle): void {
        parent::init_2($rectangle, \org\allbinary\graphics\form\FormTypeFactory::getInstance_0()->TEMP_HORIZONTAL_FORM);
    }
}

<<__DynamicallyCallable>>
function jclinit_PreGameScrollSelectionForm(): void {
    \org\allbinary\game\displayable\canvas\PreGameScrollSelectionForm::jclinit();
}

