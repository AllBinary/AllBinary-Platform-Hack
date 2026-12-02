// Generated Code Do Not Modify
namespace org\allbinary\business\context\configuration;

class ContextConfigurationDomDocumentMapping extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\document\mapping\DomDocumentMappingInterface {
    public dynamic $contextConfigurationInterface = null;
    public static bool $jci_ContextConfigurationDomDocumentMapping = false;

    public static function jclinit(): void {
        if (self::$jci_ContextConfigurationDomDocumentMapping) {
            return;
        }
        self::$jci_ContextConfigurationDomDocumentMapping = true;
    }

    public function initFields_ContextConfigurationDomDocumentMapping(): this {
        return $this;
    }
    public function jinit_ContextConfigurationDomDocumentMapping_1(dynamic $contextConfigurationInterface): this {
        $this->jinit_Object_0();
        $this->initFields_ContextConfigurationDomDocumentMapping();
        $this->contextConfigurationInterface = $contextConfigurationInterface;
        return $this;
    }
    public function toXmlDoc_0(): dynamic {
        $document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_0();
        $node = (new \org\allbinary\business\context\configuration\ContextConfigurationView())->jinit_ContextConfigurationView_1($this->contextConfigurationInterface)->toXmlNode_1($document);
        $document->appendChild_1($node);
        return $document;
    }
    public function toDomDocumentString_0(): dynamic {
        return \org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($this->toXmlDoc_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_ContextConfigurationDomDocumentMapping(): void {
    \org\allbinary\business\context\configuration\ContextConfigurationDomDocumentMapping::jclinit();
}

