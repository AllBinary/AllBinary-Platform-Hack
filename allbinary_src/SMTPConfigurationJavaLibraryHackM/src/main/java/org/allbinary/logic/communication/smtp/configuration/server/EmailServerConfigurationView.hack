// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\configuration\server;

class EmailServerConfigurationView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $emailServerConfigurationInterface = null;
    public static bool $jci_EmailServerConfigurationView = false;

    public static function jclinit(): void {
        if (self::$jci_EmailServerConfigurationView) {
            return;
        }
        self::$jci_EmailServerConfigurationView = true;
    }

    public function initFields_EmailServerConfigurationView(): this {
        return $this;
    }
    public function jinit_EmailServerConfigurationView_1_Node(dynamic $node): this {
        $this->jinit_Object_0();
        $this->initFields_EmailServerConfigurationView();
        $childNodeList = $node->getChildNodes_0();
        $server = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_2(\org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationData::$SERVER, $childNodeList);
        $accountName = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_2(\org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationData::$ACCOUNT, $childNodeList);
        $password = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_2(\org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationData::$PASSWORD, $childNodeList);
        $this->emailServerConfigurationInterface = (new \org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfiguration())->jinit_EmailServerConfiguration_3($accountName, $password, $server);
        return $this;
    }
    public function jinit_EmailServerConfigurationView_1_EmailServerConfigurationInterface(dynamic $emailServerConfigurationInterface): this {
        $this->jinit_Object_0();
        $this->initFields_EmailServerConfigurationView();
        $this->emailServerConfigurationInterface = $emailServerConfigurationInterface;
        return $this;
    }
    public function getEmailConfigurationInterface_0(): dynamic {
        return $this->emailServerConfigurationInterface;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $emailConfigurationMapping = (new \org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationMapping())->jinit_EmailServerConfigurationMapping_1($this->emailServerConfigurationInterface);
        $hashMap = $emailConfigurationMapping->toHashMap_0();
        $node = \org\allbinary\data\tree\dom\ModDomHelper::createNodeWithValueNodes_3($document, \org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationData::$NAME, $hashMap);
        return $node;
    }
    public function jinit_EmailServerConfigurationView_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'Node') || $a1 === null)) {
            return $this->jinit_EmailServerConfigurationView_1_Node($a1);
        }
        if ((\JR::isA($a1, 'EmailServerConfigurationInterface') || $a1 === null)) {
            return $this->jinit_EmailServerConfigurationView_1_EmailServerConfigurationInterface($a1);
        }
        return $this->jinit_EmailServerConfigurationView_1_Node($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_EmailServerConfigurationView(): void {
    \org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationView::jclinit();
}

