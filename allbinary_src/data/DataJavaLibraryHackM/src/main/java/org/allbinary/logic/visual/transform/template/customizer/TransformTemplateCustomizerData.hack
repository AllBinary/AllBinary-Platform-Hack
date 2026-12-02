// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer;

class TransformTemplateCustomizerData extends \java\lang\Object_ {
    public static bool $jci_TransformTemplateCustomizerData = false;
    public static dynamic $NAME = 'TEMPLATE_CUSTOMIZER_NAME';

    public static function jclinit(): void {
        if (self::$jci_TransformTemplateCustomizerData) {
            return;
        }
        self::$jci_TransformTemplateCustomizerData = true;
    }

    public function initFields_TransformTemplateCustomizerData(): this {
        return $this;
    }
    public function jinit_TransformTemplateCustomizerData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TransformTemplateCustomizerData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformTemplateCustomizerData(): void {
    \org\allbinary\logic\visual\transform\template\customizer\TransformTemplateCustomizerData::jclinit();
}

