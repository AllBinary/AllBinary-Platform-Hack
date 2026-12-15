// Generated Code Do Not Modify
namespace org\allbinary\business\time\created;

class TimeCreatedView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $timeCreated = null;
    public static bool $jci_TimeCreatedView = false;

    public static function jclinit(): void {
        if (self::$jci_TimeCreatedView) {
            return;
        }
        self::$jci_TimeCreatedView = true;
    }

    public function initFields_TimeCreatedView(): this {
        return $this;
    }
    public function jinit_TimeCreatedView_1_TimeCreated(dynamic $timeCreated): this {
        $this->jinit_Object_0();
        $this->initFields_TimeCreatedView();
        $this->setTimeCreated_1($timeCreated);
        return $this;
    }
    public function jinit_TimeCreatedView_1_Node(dynamic $node): this {
        $this->jinit_Object_0();
        $this->initFields_TimeCreatedView();
        $this->setTimeCreated_1((new \org\allbinary\business\time\created\TimeCreated())->jinit_TimeCreated_1(\org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($node)));
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        return \org\allbinary\data\tree\dom\ModDomHelper::createTextNode_3($document, \org\allbinary\business\entry\EntryData::getInstance_0()->TIMECREATED, $this->getTimeCreated_0()->toString_0());
    }
    public function getTimeCreated_0(): dynamic {
        return $this->timeCreated;
    }
    public function setTimeCreated_1(dynamic $timeCreated): void {
        $this->timeCreated = $timeCreated;
    }
    public function jinit_TimeCreatedView_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'TimeCreated') || $a1 === null)) {
            return $this->jinit_TimeCreatedView_1_TimeCreated($a1);
        }
        if ((\JR::isA($a1, 'Node') || $a1 === null)) {
            return $this->jinit_TimeCreatedView_1_Node($a1);
        }
        return $this->jinit_TimeCreatedView_1_TimeCreated($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_TimeCreatedView(): void {
    \org\allbinary\business\time\created\TimeCreatedView::jclinit();
}

