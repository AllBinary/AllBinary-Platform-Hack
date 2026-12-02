// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\item;

class BasicItemView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $basicItemData = null;
    public dynamic $itemInterface = null;
    public dynamic $vector = null;
    public static bool $jci_BasicItemView = false;

    public static function jclinit(): void {
        if (self::$jci_BasicItemView) {
            return;
        }
        self::$jci_BasicItemView = true;
    }

    public function initFields_BasicItemView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->basicItemData = \org\allbinary\business\user\commerce\inventory\item\BasicItemData::getInstance_0();
        return $this;
    }
    public function jinit_BasicItemView_2(dynamic $itemInterface, dynamic $vector): this {
        $this->jinit_Object_0();
        $this->initFields_BasicItemView();
        $this->itemInterface = $itemInterface;
        $this->vector = $vector;
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRODUCTSEARCHLOGGING)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'toXmlNode');
        }
        $hashMap = $this->itemInterface->toHashMap_0();
        $EMPTY_STRING = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $hashMap->put_2($this->basicItemData->IMAGE, $EMPTY_STRING);
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $keySet = $hashMap->keySet_0();
        $node = $document->createElement_1($this->basicItemData->ITEM);
        $nameArray = $keySet->toArray_0();
        $size2 = \JR::alen($nameArray);
        $index = 0;
        for (; ($index < $size2); $index = \JR::i32($index + 1)) {
            $name = $nameArray->a[$index];
            $value = $hashMap->get_1($name);
            $value = $stringUtil->getNonNull_1($value);
            $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, $name, $value));
        }
        $totalNode = \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, $this->basicItemData->TOTAL, \JV::toString_0($this->itemInterface->getTotal_0()));
        $node->appendChild_1($totalNode);
        $size = $this->vector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $domNodeInterface = $this->vector->get_1($index);
            $customNode = $domNodeInterface->toXmlNode_1($document);
            $node->appendChild_1($customNode);
        }
        return $node;
    }
    public function toXmlDoc_0(): dynamic {
        return null;
    }
    public function view_0(): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicItemView(): void {
    \org\allbinary\business\user\commerce\inventory\item\BasicItemView::jclinit();
}

