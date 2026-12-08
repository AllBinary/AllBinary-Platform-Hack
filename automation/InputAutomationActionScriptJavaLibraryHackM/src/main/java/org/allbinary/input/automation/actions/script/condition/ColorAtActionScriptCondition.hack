// Generated Code Do Not Modify
namespace org\allbinary\input\automation\actions\script\condition;

class ColorAtActionScriptCondition extends \org\allbinary\input\automation\actions\script\condition\BasicProfileActionScriptCondition implements \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionInterface {
    public dynamic $logUtil = null;
    public dynamic $colorAtActionScriptConditionJPanel = null;
    public dynamic $point = null;
    public dynamic $colorRangeInterface = null;
    public static bool $jci_ColorAtActionScriptCondition = false;
    public static dynamic $NAME = 'If Color At';

    public static function jclinit(): void {
        if (self::$jci_ColorAtActionScriptCondition) {
            return;
        }
        self::$jci_ColorAtActionScriptCondition = true;
    }

    public function initFields_ColorAtActionScriptCondition(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->colorRangeInterface = (new \org\allbinary\media\image\analysis\ColorRange())->jinit_ColorRange_0();
        return $this;
    }
    public function jinit_ColorAtActionScriptCondition_1(dynamic $node): this {
        $this->jinit_BasicProfileActionScriptCondition_2(self::$NAME, $node);
        $this->initFields_ColorAtActionScriptCondition();
        $this->point = (new \java\awt\Point())->jinit_Point_2(0, 0);
        $actionNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$NAME, $node->getChildNodes_0());
        if (($actionNode !== null)) {
            $nodeList = $actionNode->getChildNodes_0();
            $index = 0;
            for (; ($index < $nodeList->getLength_0()); $index = \JR::i32($index + 1)) {
                $childNode = $nodeList->item_1($index);
                if ((\JV::compareTo_1($childNode->getNodeName_0(), \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$LOCATION_X) == 0)) {
                    $locationX = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($childNode);
                    $this->point->x = \java\lang\Integer::valueOf_1($locationX);
                } else if ((\JV::compareTo_1($childNode->getNodeName_0(), \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$LOCATION_Y) == 0)) {
                    $locationY = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($childNode);
                    $this->point->y = \java\lang\Integer::valueOf_1($locationY);
                } else if ((\JV::compareTo_1($childNode->getNodeName_0(), \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$MIN_RED) == 0)) {
                    $string = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($childNode);
                    $this->getColorRangeInterface_0()->setMinRed_1(\java\lang\Integer::valueOf_1($string));
                } else if ((\JV::compareTo_1($childNode->getNodeName_0(), \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$MAX_RED) == 0)) {
                    $string = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($childNode);
                    $this->getColorRangeInterface_0()->setMaxRed_1(\java\lang\Integer::valueOf_1($string));
                } else if ((\JV::compareTo_1($childNode->getNodeName_0(), \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$MIN_GREEN) == 0)) {
                    $string = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($childNode);
                    $this->getColorRangeInterface_0()->setMinGreen_1(\java\lang\Integer::valueOf_1($string));
                } else if ((\JV::compareTo_1($childNode->getNodeName_0(), \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$MAX_GREEN) == 0)) {
                    $string = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($childNode);
                    $this->getColorRangeInterface_0()->setMaxGreen_1(\java\lang\Integer::valueOf_1($string));
                } else if ((\JV::compareTo_1($childNode->getNodeName_0(), \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$MIN_BLUE) == 0)) {
                    $string = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($childNode);
                    $this->getColorRangeInterface_0()->setMinBlue_1(\java\lang\Integer::valueOf_1($string));
                } else if ((\JV::compareTo_1($childNode->getNodeName_0(), \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$MAX_BLUE) == 0)) {
                    $string = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($childNode);
                    $this->getColorRangeInterface_0()->setMaxBlue_1(\java\lang\Integer::valueOf_1($string));
                }
            }
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Color At Action Script Condition Node Null'));
        }
        $this->init_0();
        return $this;
    }
    public function jinit_ColorAtActionScriptCondition_0(): this {
        $this->jinit_BasicProfileActionScriptCondition_1(self::$NAME);
        $this->initFields_ColorAtActionScriptCondition();
        $this->point = (new \java\awt\Point())->jinit_Point_2(0, 0);
        $this->init_0();
        return $this;
    }
    public function init_0(): void {
        $this->colorAtActionScriptConditionJPanel = (new \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionJPanel())->jinit_ColorAtActionScriptConditionJPanel_1($this);
    }
    public function getPoint_0(): dynamic {
        return $this->point;
    }
    public function setPoint_1(dynamic $point): void {
        $this->point = $point;
    }
    public function showDialog_0(): void {
        $this->colorAtActionScriptConditionJPanel->getColorAtActionJDialog_0()->setVisible_1(true);
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2(\org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$LOCATION_X, \java\lang\Integer::toString_1($this->getPoint_0()->x));
        $hashMap->put_2(\org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$LOCATION_Y, \java\lang\Integer::toString_1($this->getPoint_0()->y));
        $hashMap->put_2(\org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$MIN_RED, \java\lang\Integer::toString_1($this->getColorRangeInterface_0()->getMinRed_0()));
        $hashMap->put_2(\org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$MAX_RED, \java\lang\Integer::toString_1($this->getColorRangeInterface_0()->getMaxRed_0()));
        $hashMap->put_2(\org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$MIN_GREEN, \java\lang\Integer::toString_1($this->getColorRangeInterface_0()->getMinGreen_0()));
        $hashMap->put_2(\org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$MAX_GREEN, \java\lang\Integer::toString_1($this->getColorRangeInterface_0()->getMaxGreen_0()));
        $hashMap->put_2(\org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$MIN_BLUE, \java\lang\Integer::toString_1($this->getColorRangeInterface_0()->getMinBlue_0()));
        $hashMap->put_2(\org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$MAX_BLUE, \java\lang\Integer::toString_1($this->getColorRangeInterface_0()->getMaxBlue_0()));
        $this->logUtil->putF_3(('HashMap: ' . \JR::s($hashMap->toString_0())), $this, 'toHashMap()');
        return $hashMap;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $node = parent::toXmlNode_1($document);
        $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNodeWithValueNodes_3($document, \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$NAME, $this->toHashMap_0()));
        return $node;
    }
    public function shouldProcess_1_long(int $frame): bool {
        $capturedBufferedImageCacheable = (\org\allbinary\input\media\image\capture\CapturedBufferedImagesCacheSingleton::getInstance_0())->get_1(\java\lang\Long::valueOf_1($frame));
        $bufferedImage = $capturedBufferedImageCacheable->getBufferedImage_0();
        $automaticCacheInterface = \org\allbinary\graphics\color\ColorCacheFactory::getInstance_0();
        $colorInteger = \java\lang\Integer::valueOf_1($bufferedImage->getRGB_2($this->getPoint_0()->x, $this->getPoint_0()->y));
        $colorCacheable = $automaticCacheInterface->get_1($colorInteger);
        $color = $colorCacheable->getColor_0();
        if ($this->colorRangeInterface->isInRange_1($color)) {
            return parent::shouldProcess_1($frame);
        }
        return false;
    }
    public function log_0(): void {
        $message = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('getPoint(): ')->append_1($this->getPoint_0()->toString_0())->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE)->append_1($this->getColorRangeInterface_0()->toString_0())->toString_0();
        $this->logUtil->putF_3($message, $this, 'log');
    }
    public function getColorRangeInterface_0(): dynamic {
        return $this->colorRangeInterface;
    }
    public function setColorRangeInterface_1(dynamic $colorRangeInterface): void {
        $this->colorRangeInterface = $colorRangeInterface;
    }
    public function shouldProcess_1_Long(dynamic $a1): bool {
        return \JR::dyn((new \ReflectionMethod(parent::class, 'shouldProcess_1'))->invoke($this, $a1));
    }
    public function shouldProcess_1(mixed $a1): bool {
        if (\JR::isInt($a1)) {
            return $this->shouldProcess_1_long(\JR::asInt($a1));
        }
        if (\JR::isInt($a1)) {
            return $this->shouldProcess_1_Long(\JR::dyn($a1));
        }
        return $this->shouldProcess_1_long(\JR::asInt($a1));
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorAtActionScriptCondition(): void {
    \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptCondition::jclinit();
}

