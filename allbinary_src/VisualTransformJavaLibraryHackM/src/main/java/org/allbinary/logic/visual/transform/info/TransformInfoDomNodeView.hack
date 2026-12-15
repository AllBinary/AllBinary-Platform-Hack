// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info;

class TransformInfoDomNodeView extends \org\allbinary\logic\visual\transform\info\TransformInfoDomNode implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public static bool $jci_TransformInfoDomNodeView = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoDomNodeView) {
            return;
        }
        self::$jci_TransformInfoDomNodeView = true;
    }

    public function initFields_TransformInfoDomNodeView(): this {
        return $this;
    }
    public function jinit_TransformInfoDomNodeView_2_TransformInfoInterface_String(dynamic $transformInfoInterface, dynamic $mapping): this {
        $this->jinit_TransformInfoDomNode_2($transformInfoInterface, $mapping);
        $this->initFields_TransformInfoDomNodeView();
        return $this;
    }
    public function jinit_TransformInfoDomNodeView_1_TransformInfoInterface(dynamic $transformInfoInterface): this {
        $this->jinit_TransformInfoDomNode_1($transformInfoInterface);
        $this->initFields_TransformInfoDomNodeView();
        return $this;
    }
    public function jinit_TransformInfoDomNodeView_2_String_String(dynamic $name, dynamic $mappedName): this {
        $this->jinit_TransformInfoDomNode_2($name, $mappedName);
        $this->initFields_TransformInfoDomNodeView();
        return $this;
    }
    public function jinit_TransformInfoDomNodeView_1_String(dynamic $name): this {
        $this->jinit_TransformInfoDomNode_2($name, null);
        $this->initFields_TransformInfoDomNodeView();
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $transformInfoData = \org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0();
        $subViewNode = $document->createElement_1($transformInfoData->NAME);
        $viewNameAttr = $document->createAttribute_1($transformInfoData->NAME);
        $viewNameAttr->setValue_1($this->getTransformInfoInterface_0()->getName_0());
        $componentNodeAttributes = $subViewNode->getAttributes_0();
        $componentNodeAttributes->setNamedItem_1($viewNameAttr);
        if (($this->getMappedName_0() !== null)) {
            $mappedNameAttr = $document->createAttribute_1($transformInfoData->MAPPED);
            $mappedNameAttr->setValue_1($this->getMappedName_0());
            $componentNodeAttributes->setNamedItem_1($mappedNameAttr);
        }
        return $subViewNode;
    }
    public function jinit_TransformInfoDomNodeView_2(dynamic $a1, dynamic $a2): this {
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isStr($a2) || $a2 === null)) {
            return $this->jinit_TransformInfoDomNodeView_2_String_String($a1, $a2);
        }
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null) && (\JR::isStr($a2) || $a2 === null)) {
            return $this->jinit_TransformInfoDomNodeView_2_TransformInfoInterface_String($a1, $a2);
        }
        return $this->jinit_TransformInfoDomNodeView_2_String_String($a1, $a2);
    }
    public function jinit_TransformInfoDomNodeView_1(dynamic $a1): this {
        if ((\JR::isStr($a1) || $a1 === null)) {
            return $this->jinit_TransformInfoDomNodeView_1_String($a1);
        }
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null)) {
            return $this->jinit_TransformInfoDomNodeView_1_TransformInfoInterface($a1);
        }
        return $this->jinit_TransformInfoDomNodeView_1_String($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoDomNodeView(): void {
    \org\allbinary\logic\visual\transform\info\TransformInfoDomNodeView::jclinit();
}

