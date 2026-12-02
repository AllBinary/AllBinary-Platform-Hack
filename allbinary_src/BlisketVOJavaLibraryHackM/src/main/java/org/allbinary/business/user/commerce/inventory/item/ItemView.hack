// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\item;

class ItemView extends \java\lang\Object_ {
    public dynamic $itemInterface = null;
    public dynamic $vector = null;
    public static bool $jci_ItemView = false;

    public static function jclinit(): void {
        if (self::$jci_ItemView) {
            return;
        }
        self::$jci_ItemView = true;
    }

    public function initFields_ItemView(): this {
        return $this;
    }
    public function jinit_ItemView_2(dynamic $itemInterface, dynamic $vector): this {
        $this->jinit_Object_0();
        $this->initFields_ItemView();
        $this->itemInterface = $itemInterface;
        $this->vector = $vector;
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $hashMap = $this->itemInterface->toHashMap_0();
        $keySet = $hashMap->keySet_0();
        $node = $document->createElement_1(\org\allbinary\business\user\commerce\inventory\item\ItemData::$ITEM);
        $basicItemView = (new \org\allbinary\business\user\commerce\inventory\item\BasicItemView())->jinit_BasicItemView_2($this->itemInterface, $this->vector);
        $node->appendChild_1($basicItemView->toXmlNode_1($document));
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $nameArray = $keySet->toArray_0();
        $size = \JR::alen($nameArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $name = $nameArray->a[$index];
            $value = $hashMap->get_1($name);
            $value = $stringUtil->getNonNull_1($value);
            $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, $name, $value));
        }
        $shippingAddressNode = $document->createElement_1(\org\allbinary\business\user\address\StreetAddressData::$NAME);
        $shippingAddressNode->appendChild_1($this->itemInterface->getShippingAddress_0()->toXmlNode_1($document));
        return $node;
    }
}

<<__DynamicallyCallable>>
function jclinit_ItemView(): void {
    \org\allbinary\business\user\commerce\inventory\item\ItemView::jclinit();
}

