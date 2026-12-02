// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info;

class TransformInfoBasic extends \org\allbinary\business\context\AbContext implements \org\allbinary\logic\visual\transform\info\TransformInfoHttpInterface {
    public dynamic $storeFrontInterface = null;
    public static bool $jci_TransformInfoBasic = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoBasic) {
            return;
        }
        self::$jci_TransformInfoBasic = true;
    }

    public function initFields_TransformInfoBasic(): this {
        return $this;
    }
    public function jinit_TransformInfoBasic_3(dynamic $storeFrontInterface, dynamic $propertiesHashMap, dynamic $pageContext): this {
        $this->jinit_AbContext_2($propertiesHashMap, $pageContext);
        $this->initFields_TransformInfoBasic();
        $this->storeFrontInterface = $storeFrontInterface;
        return $this;
    }
    public function getStoreName_0(): dynamic {
        return $this->storeFrontInterface->getName_0();
    }
    public function log_0(): dynamic {
        return $this->commonStrings->NOT_IMPLEMENTED;
    }
    public function override_1(dynamic $hashMap): void {
    }
    public function getName_0(): dynamic {
        return null;
    }
    public function getObjectFile_0(): dynamic {
        return null;
    }
    public function getObject_0(): dynamic {
        return null;
    }
    public function getObjectConfigInterface_0(): dynamic {
        return null;
    }
    public function setObjectConfigInterface_1(dynamic $transformInfoObjectConfigInterface): void {
    }
    public function getTemplateFilePath_0(): dynamic {
        return null;
    }
    public function getTemplateFile_0(): dynamic {
        return null;
    }
    public function getTemplate_0(): dynamic {
        return null;
    }
    public function getDataFilePath_0(): dynamic {
        return null;
    }
    public function getDataFile_0(): dynamic {
        return null;
    }
    public function getDataDocument_0(): dynamic {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function setName_1(dynamic $value): void {
    }
    public function setStoreName_1(dynamic $value): void {
    }
    public function setObjectFile_1(dynamic $value): void {
    }
    public function setObject_1(dynamic $anyType): void {
    }
    public function setObjectConfigFile_1(dynamic $value): void {
    }
    public function setTemplateFile_1(dynamic $value): void {
    }
    public function setTemplate_1(dynamic $value): void {
    }
    public function setDataFile_1(dynamic $value): void {
    }
    public function setData_1(dynamic $value): void {
    }
    public function setChild_0(): void {
    }
    public function isChild_0(): bool {
        return true;
    }
    public function getImportUriPath_0(): dynamic {
        return null;
    }
    public function setImportUriPath_1(dynamic $importUriPath): void {
    }
    public function getKey_0(): dynamic {
        return null;
    }
    public function toVector_0(): dynamic {
        return null;
    }
    public function toHashMap_0(): dynamic {
        return null;
    }
    public function getWeblisketSession_0(): dynamic {
        return parent::getWeblisketSession_0();
    }
    public function getPageContext_0(): dynamic {
        return parent::getPageContext_0();
    }
    public function getPropertiesHashMap_0(): dynamic {
        return parent::getPropertiesHashMap_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoBasic(): void {
    \org\allbinary\logic\visual\transform\info\TransformInfoBasic::jclinit();
}

