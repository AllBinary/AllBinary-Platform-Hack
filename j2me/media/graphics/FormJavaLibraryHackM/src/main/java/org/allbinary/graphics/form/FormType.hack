// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class FormType extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_FormType = false;

    public static function jclinit(): void {
        if (self::$jci_FormType) {
            return;
        }
        self::$jci_FormType = true;
    }

    public function initFields_FormType(): this {
        return $this;
    }
    public function jinit_FormType_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_FormType();
        $this->name = $name;
        return $this;
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_FormType(): void {
    \org\allbinary\graphics\form\FormType::jclinit();
}

