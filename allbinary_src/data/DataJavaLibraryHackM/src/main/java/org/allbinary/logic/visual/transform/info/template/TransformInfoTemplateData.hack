// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info\template;

class TransformInfoTemplateData extends \java\lang\Object_ {
    public dynamic $UNCRYPTED_EXTENSION = null;
    public dynamic $ENCRYPTED_EXTENSION = null;
    public static bool $jci_TransformInfoTemplateData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoTemplateData) {
            return;
        }
        self::$jci_TransformInfoTemplateData = true;
        self::$instance = (new \org\allbinary\logic\visual\transform\info\template\TransformInfoTemplateData())->jinit_TransformInfoTemplateData_0();
    }

    public function initFields_TransformInfoTemplateData(): this {
        $this->UNCRYPTED_EXTENSION = 'xsl';
        $this->ENCRYPTED_EXTENSION = 'abv';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TransformInfoTemplateData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfoTemplateData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoTemplateData(): void {
    \org\allbinary\logic\visual\transform\info\template\TransformInfoTemplateData::jclinit();
}

