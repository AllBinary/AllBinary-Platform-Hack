// Generated Code Do Not Modify
namespace tags\generic;

class GenericViewTag extends \tags\TransformTag {
    public dynamic $logUtil = null;
    public dynamic $output = null;
    public dynamic $file = null;
    public static bool $jci_GenericViewTag = false;

    public static function jclinit(): void {
        if (self::$jci_GenericViewTag) {
            return;
        }
        self::$jci_GenericViewTag = true;
    }

    public function initFields_GenericViewTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_GenericViewTag_0(): this {
        $this->jinit_TransformTag_0();
        $this->initFields_GenericViewTag();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function setOutput_1(dynamic $value): void {
        $this->output = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\io\InputOutputTypeData::getInstance_0()->NAME, $this->output);
    }
    public function setFile_1(dynamic $value): void {
        $this->file = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\io\InputOutputTypeData::getInstance_0()->FILE, $this->file);
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericViewTag(): void {
    \tags\generic\GenericViewTag::jclinit();
}

