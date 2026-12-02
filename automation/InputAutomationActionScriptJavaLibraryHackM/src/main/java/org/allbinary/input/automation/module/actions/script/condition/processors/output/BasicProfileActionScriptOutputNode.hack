// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\actions\script\condition\processors\output;

class BasicProfileActionScriptOutputNode extends \java\lang\Object_ {
    public static bool $jci_BasicProfileActionScriptOutputNode = false;

    public static function jclinit(): void {
        if (self::$jci_BasicProfileActionScriptOutputNode) {
            return;
        }
        self::$jci_BasicProfileActionScriptOutputNode = true;
    }

    public function initFields_BasicProfileActionScriptOutputNode(): this {
        return $this;
    }
    public function jinit_BasicProfileActionScriptOutputNode_1(dynamic $node): this {
        $this->jinit_Object_0();
        $this->initFields_BasicProfileActionScriptOutputNode();
        $actionNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\input\automation\module\actions\script\condition\processors\output\GenericProfileActionScriptOutputData::$NAME, $node->getChildNodes_0());
        return $this;
    }
    public function jinit_BasicProfileActionScriptOutputNode_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicProfileActionScriptOutputNode();
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $node = $document->createElement_1(\org\allbinary\input\automation\module\actions\script\condition\processors\output\GenericProfileActionScriptOutputData::$NAME);
        return $node;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicProfileActionScriptOutputNode(): void {
    \org\allbinary\input\automation\module\actions\script\condition\processors\output\BasicProfileActionScriptOutputNode::jclinit();
}

