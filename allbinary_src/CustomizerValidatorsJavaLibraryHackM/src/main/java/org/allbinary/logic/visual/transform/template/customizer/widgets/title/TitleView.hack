// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\widgets\title;

class TitleView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $title = null;
    public static bool $jci_TitleView = false;
    public static dynamic $NAME = 'None';

    public static function jclinit(): void {
        if (self::$jci_TitleView) {
            return;
        }
        self::$jci_TitleView = true;
    }

    public function initFields_TitleView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_TitleView_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TitleView();
        $this->title = self::$NAME;
        return $this;
    }
    public function jinit_TitleView_1_Node(dynamic $node): this {
        $this->jinit_Object_0();
        $this->initFields_TitleView();
        $titleTextNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleData::getInstance_0()->TEXT, $node->getChildNodes_0());
        $valueNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\data\tree\dom\DomData::$VALUE, $titleTextNode->getChildNodes_0());
        $this->title = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($valueNode);
        if (\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($this->title)) {
            $this->title = self::$NAME;
        }
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('Title: ' . \JR::str($this->getTitle_0())), $this, 'Consructor()');
        }
        return $this;
    }
    public function jinit_TitleView_1_HashMap(dynamic $hashMap): this {
        $this->jinit_Object_0();
        $this->initFields_TitleView();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('HashMap: ' . \JR::s($hashMap->toString_0())), $this, $this->commonStrings->CONSTRUCTOR);
        }
        $this->getFormData_1($hashMap);
        return $this;
    }
    public function getTitle_0(): dynamic {
        return $this->title;
    }
    public function getFormData_1(dynamic $hashMap): void {
        $this->title = $hashMap->get_1(\org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleData::getInstance_0()->TEXT);
        if (\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($this->title)) {
            $this->title = self::$NAME;
        }
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2(\org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleData::getInstance_0()->TEXT, $this->getTitle_0());
        return $hashMap;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $hashMap = $this->toHashMap_0();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('TitleView HashMap: ' . \JR::s($hashMap->toString_0())), $this, 'toXmlNode()');
        }
        return \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleData::getInstance_0()->NAME, $hashMap);
    }
    public function jinit_TitleView_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'Node') || $a1 === null)) {
            return $this->jinit_TitleView_1_Node($a1);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null)) {
            return $this->jinit_TitleView_1_HashMap($a1);
        }
        return $this->jinit_TitleView_1_Node($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_TitleView(): void {
    \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleView::jclinit();
}

