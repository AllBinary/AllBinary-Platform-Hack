// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info;

class TransformInfoProperties extends \java\lang\Object_ {
    public dynamic $name = null;
    public dynamic $label = null;
    public dynamic $description = null;
    public dynamic $objectFileName = null;
    public dynamic $objectConfigFileName = null;
    public dynamic $templateFileName = null;
    public static bool $jci_TransformInfoProperties = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoProperties) {
            return;
        }
        self::$jci_TransformInfoProperties = true;
    }

    public function initFields_TransformInfoProperties(): this {
        return $this;
    }
    public function jinit_TransformInfoProperties_6(dynamic $name, dynamic $label, dynamic $description, dynamic $objectFileName, dynamic $objectConfigFileName, dynamic $templateFileName): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfoProperties();
        $this->name = $name;
        $this->label = $label;
        $this->description = $description;
        $this->objectFileName = $objectFileName;
        $this->templateFileName = $templateFileName;
        $this->objectConfigFileName = $objectConfigFileName;
        return $this;
    }
    public function setName_1(dynamic $value): void {
        $this->name = $value;
    }
    public function setDescription_1(dynamic $value): void {
        $this->description = $value;
    }
    public function setViewFile_1(dynamic $value): void {
        $this->objectFileName = $value;
    }
    public function setTemplateFile_1(dynamic $value): void {
        $this->templateFileName = $value;
    }
    public function setObjectConfigFile_1(dynamic $value): void {
        $this->objectConfigFileName = $value;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function getLabel_0(): dynamic {
        return $this->label;
    }
    public function getDescription_0(): dynamic {
        return $this->description;
    }
    public function getViewFile_0(): dynamic {
        return $this->objectFileName;
    }
    public function getTemplateFile_0(): dynamic {
        return $this->templateFileName;
    }
    public function getObjectConfigFile_0(): dynamic {
        return $this->objectConfigFileName;
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoProperties(): void {
    \org\allbinary\logic\visual\transform\info\TransformInfoProperties::jclinit();
}

