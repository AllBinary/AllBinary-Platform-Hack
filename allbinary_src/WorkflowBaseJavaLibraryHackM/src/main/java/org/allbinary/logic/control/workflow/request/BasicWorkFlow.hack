// Generated Code Do Not Modify
namespace org\allbinary\logic\control\workflow\request;

class BasicWorkFlow extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $workFlowDoc = null;
    public dynamic $workFlowName = null;
    public dynamic $storeName = null;
    public static bool $jci_BasicWorkFlow = false;

    public static function jclinit(): void {
        if (self::$jci_BasicWorkFlow) {
            return;
        }
        self::$jci_BasicWorkFlow = true;
    }

    public function initFields_BasicWorkFlow(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_BasicWorkFlow_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicWorkFlow();
        $this->workFlowName = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->workFlowDoc = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_0();
        $workFlowNode = $this->workFlowDoc->createElement_1(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->WORKFLOW);
        $this->workFlowDoc->appendChild_1($workFlowNode);
        return $this;
    }
    public function jinit_BasicWorkFlow_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_Object_0();
        $this->initFields_BasicWorkFlow();
        $weblisketSession = (new \org\allbinary\logic\communication\http\request\session\WeblisketSession())->jinit_WeblisketSession_2($hashMap, $pageContext);
        $this->storeName = $weblisketSession->getStoreName_0();
        $requestHashMap = (new \org\allbinary\logic\communication\http\request\RequestParams())->jinit_RequestParams_1($pageContext)->toHashMap_0();
        $this->workFlowName = $requestHashMap->get_1(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->NAME);
        $this->workFlowDoc = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_1($requestHashMap->get_1(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->DATA));
        return $this;
    }
    public function jinit_BasicWorkFlow_1(dynamic $hashMap): this {
        $this->jinit_Object_0();
        $this->initFields_BasicWorkFlow();
        $this->workFlowName = $hashMap->get_1(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->NAME);
        $this->storeName = $hashMap->get_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME);
        $this->workFlowDoc = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_1($hashMap->get_1(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->DATA));
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->workFlowName;
    }
    public function getStoreName_0(): dynamic {
        return $this->storeName;
    }
    public function getKey_0(): dynamic {
        return $this->getName_0();
    }
    public function toVector_0(): dynamic {
        $values = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $values->add_1($this->workFlowName);
        $values->add_1($this->storeName);
        $values->add_1(\org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($this->workFlowDoc));
        $calendar = \java\util\Calendar::getInstance_0();
        $time = \JR::newString(\JN::toString_0(\JR::box('Long', $calendar->getTimeInMillis_0())));
        $values->add_1($time);
        $values->add_1($time);
        return $values;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->NAME, $this->workFlowName);
        $hashMap->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $this->storeName);
        $hashMap->put_2(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->DATA, \org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($this->workFlowDoc));
        $calendar = \java\util\Calendar::getInstance_0();
        $time = \JR::newString(\JN::toString_0(\JR::box('Long', $calendar->getTimeInMillis_0())));
        $hashMap->put_2(\org\allbinary\business\entry\EntryData::getInstance_0()->LASTMODIFIED, $time);
        return $hashMap;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            $hashMap = $this->toHashMap_0();
            $keySet = $hashMap->keySet_0();
            $node = $document->createElement_1(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->WORKFLOW);
            $nameArray = $keySet->toArray_0();
            $size = \JR::alen($nameArray);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $name = $nameArray->a[$index];
                $value = $hashMap->get_1($name);
                $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, $name, $value));
            }
            return $node;
        } catch (\Throwable $jxN74546) {
            $jcN74546 = \JR::caught($jxN74546);
            if (($jcN74546 is \java\lang\Exception)) {
                $e = $jcN74546;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toXmlNode()', $e);
            }
            return null;
            } else {
                throw $jxN74546;
            }
        }
    }
    public function toXmlDoc_0(): dynamic {
        try {
            return $this->workFlowDoc;
        } catch (\Throwable $jxN75314) {
            $jcN75314 = \JR::caught($jxN75314);
            if (($jcN75314 is \java\lang\Exception)) {
                $e = $jcN75314;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toXmlDoc()', $e);
            }
            return null;
            } else {
                throw $jxN75314;
            }
        }
    }
    public function isValid_0(): dynamic {
        try {
            $returnBoolean = true;
            if (($this->workFlowName === null)) {
                $returnBoolean = false;
            }
            return $returnBoolean;
        } catch (\Throwable $jxN75531) {
            $jcN75531 = \JR::caught($jxN75531);
            if (($jcN75531 is \java\lang\Exception)) {
                $e = $jcN75531;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN75531;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if (($this->workFlowName === null)) {
                $stringBuffer->append_1('No WorkFlow name specified.');
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN75868) {
            $jcN75868 = \JR::caught($jxN75868);
            if (($jcN75868 is \java\lang\Exception)) {
                $e = $jcN75868;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN75868;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicWorkFlow(): void {
    \org\allbinary\logic\control\workflow\request\BasicWorkFlow::jclinit();
}

