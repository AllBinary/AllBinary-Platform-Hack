// Generated Code Do Not Modify
namespace workflows\template\data;

class Properties extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $propertiesHashMap = null;
    public static bool $jci_Properties = false;

    public static function jclinit(): void {
        if (self::$jci_Properties) {
            return;
        }
        self::$jci_Properties = true;
    }

    public function initFields_Properties(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_Properties_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Properties();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
            $this->logUtil->putF_3('Start/Tag', $this, $this->commonStrings->CONSTRUCTOR);
        }
        $this->propertiesHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        return $this;
    }
    public function getPropertiesHashMap_0(): dynamic {
        return $this->propertiesHashMap;
    }
    public function doEndTag_0(): int {
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
            $this->logUtil->putF_3('Tag Ended', $this, 'doEndTag');
        }
        $this->propertiesHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        return \javax\servlet\jsp\tagext\TagSupport::$EVAL_PAGE;
    }
}

<<__DynamicallyCallable>>
function jclinit_Properties(): void {
    \workflows\template\data\Properties::jclinit();
}

