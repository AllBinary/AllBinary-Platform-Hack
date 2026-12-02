// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log\config;

class LogConfig extends \java\lang\Object_ {
    public bool $isEnabled = false;
    public dynamic $name = null;
    public dynamic $description = null;
    public dynamic $path = null;
    public dynamic $fileName = null;
    public static bool $jci_LogConfig = false;

    public static function jclinit(): void {
        if (self::$jci_LogConfig) {
            return;
        }
        self::$jci_LogConfig = true;
    }

    public function initFields_LogConfig(): this {
        return $this;
    }
    public function jinit_LogConfig_4(dynamic $aName, dynamic $aDescription, dynamic $aPath, dynamic $aFileName): this {
        $this->jinit_Object_0();
        $this->initFields_LogConfig();
        $this->isEnabled = false;
        $this->name = $aName;
        $this->description = $aDescription;
        $this->path = $aPath;
        $this->fileName = $aFileName;
        return $this;
    }
    public function jinit_LogConfig_1(dynamic $node): this {
        $this->jinit_Object_0();
        $this->initFields_LogConfig();
        $enabledValueNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\business\entry\EntryData::getInstance_0()->ENABLE, $node->getChildNodes_0());
        $isEnabledString = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($enabledValueNode);
        $this->isEnabled = \org\allbinary\logic\java\bool\BooleanUtil::getInstance_0()->getFromString_1($isEnabledString);
        $logConfigData = \org\allbinary\logic\communication\log\config\LogConfigData::getInstance_0();
        $nameValueNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2($logConfigData->NAME, $node->getChildNodes_0());
        $this->name = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($nameValueNode);
        $descriptionValueNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2($logConfigData->DESCRIPTION, $node->getChildNodes_0());
        $this->description = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($descriptionValueNode);
        $fileValueNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2($logConfigData->FILE, $node->getChildNodes_0());
        $this->fileName = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($fileValueNode);
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function isEnabled_0(): bool {
        return $this->isEnabled;
    }
    public function enable_0(): void {
        $this->isEnabled = true;
    }
    public function disable_0(): void {
        $this->isEnabled = false;
    }
    public function getDescription_0(): dynamic {
        return $this->description;
    }
    public function getFileName_0(): dynamic {
        return $this->fileName;
    }
    public function setName_1(dynamic $value): void {
        $this->name = $value;
    }
    public function setDescription_1(dynamic $value): void {
        $this->description = $value;
    }
    public function setPath_1(dynamic $value): void {
        $this->path = $value;
    }
    public function setFileName_1(dynamic $value): void {
        $this->fileName = $value;
    }
    public function getTypeVector_0(): dynamic {
        $logKeyVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $logKeyVector;
    }
}

<<__DynamicallyCallable>>
function jclinit_LogConfig(): void {
    \org\allbinary\logic\communication\log\config\LogConfig::jclinit();
}

