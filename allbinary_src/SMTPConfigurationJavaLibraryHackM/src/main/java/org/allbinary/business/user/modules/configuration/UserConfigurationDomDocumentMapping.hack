// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\configuration;

class UserConfigurationDomDocumentMapping extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\document\mapping\DomDocumentMappingInterface {
    public dynamic $userConfigurationInterface = null;
    public static bool $jci_UserConfigurationDomDocumentMapping = false;

    public static function jclinit(): void {
        if (self::$jci_UserConfigurationDomDocumentMapping) {
            return;
        }
        self::$jci_UserConfigurationDomDocumentMapping = true;
    }

    public function initFields_UserConfigurationDomDocumentMapping(): this {
        return $this;
    }
    public function jinit_UserConfigurationDomDocumentMapping_1(dynamic $userConfigurationInterface): this {
        $this->jinit_Object_0();
        $this->initFields_UserConfigurationDomDocumentMapping();
        $this->userConfigurationInterface = $userConfigurationInterface;
        return $this;
    }
    public function toXmlDoc_0(): dynamic {
        $document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_0();
        $node = (new \org\allbinary\business\user\modules\configuration\UserConfigurationView())->jinit_UserConfigurationView_1($this->userConfigurationInterface)->toXmlNode_1($document);
        $document->appendChild_1($node);
        return $document;
    }
    public function toDomDocumentString_0(): dynamic {
        return \org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($this->toXmlDoc_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_UserConfigurationDomDocumentMapping(): void {
    \org\allbinary\business\user\modules\configuration\UserConfigurationDomDocumentMapping::jclinit();
}

