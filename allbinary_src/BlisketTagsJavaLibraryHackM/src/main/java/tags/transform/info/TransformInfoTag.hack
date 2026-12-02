// Generated Code Do Not Modify
namespace tags\transform\info;

class TransformInfoTag extends \tags\ModifyTag {
    public dynamic $logUtil = null;
    public dynamic $name = null;
    public dynamic $storeName = null;
    public dynamic $objectFile = null;
    public dynamic $anyType = null;
    public dynamic $objectConfigFile = null;
    public dynamic $objectConfig = null;
    public dynamic $templateFile = null;
    public dynamic $template = null;
    public dynamic $dataFile = null;
    public dynamic $data = null;
    public dynamic $type = null;
    public static bool $jci_TransformInfoTag = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoTag) {
            return;
        }
        self::$jci_TransformInfoTag = true;
    }

    public function initFields_TransformInfoTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TransformInfoTag_0(): this {
        $this->jinit_ModifyTag_1((new \taghelpers\transform\info\TransformInfoRequestHelperFactory())->jinit_TransformInfoRequestHelperFactory_0());
        $this->initFields_TransformInfoTag();
        return $this;
    }
    public function jinit_TransformInfoTag_1(dynamic $tagHelperFactoryInterface): this {
        $this->jinit_ModifyTag_1($tagHelperFactoryInterface);
        $this->initFields_TransformInfoTag();
        return $this;
    }
    public function setName_1(dynamic $value): void {
        $this->name = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->NAME, $this->name);
    }
    public function setStoreName_1(dynamic $value): void {
        $this->storeName = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $this->storeName);
    }
    public function setObjectFile_1(dynamic $value): void {
        $this->objectFile = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->OBJECTFILENAME, $this->objectFile);
    }
    public function setObject_1(dynamic $value): void {
        $this->anyType = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->OBJECT, $this->anyType);
    }
    public function setTemplateFile_1(dynamic $value): void {
        $this->templateFile = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->TEMPLATEFILENAME, $this->templateFile);
    }
    public function setTemplate_1(dynamic $value): void {
        $this->template = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->TEMPLATE, $this->template);
    }
    public function setDataFile_1(dynamic $value): void {
        $this->dataFile = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->DATAFILENAME, $this->dataFile);
    }
    public function setData_1(dynamic $value): void {
        $this->data = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->DATA, $this->data);
    }
    public function setObjectConfigFile_1(dynamic $value): void {
        $this->objectConfigFile = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->OBJECTCONFIGFILENAME, $this->objectConfigFile);
    }
    public function setObjectConfig_1(dynamic $value): void {
        $this->objectConfig = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->OBJECTCONFIG, $this->objectConfig);
    }
    public function setType_1(dynamic $value): void {
        $this->type = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\io\OutputTypeData::getInstance_0()->NAME, $this->type);
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
            $this->logUtil->putF_3(('TransformInfoTag type set: ' . \JR::s($this->type)), $this, 'setType');
        }
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function getObjectFile_0(): dynamic {
        return $this->objectFile;
    }
    public function doStartTag_0(): int {
        try {
            return parent::doStartTag_0();
        } catch (\Throwable $jxN71308) {
            $jcN71308 = \JR::caught($jxN71308);
            if (($jcN71308 is \java\lang\Exception)) {
                $e = $jcN71308;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN71308;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoTag(): void {
    \tags\transform\info\TransformInfoTag::jclinit();
}

