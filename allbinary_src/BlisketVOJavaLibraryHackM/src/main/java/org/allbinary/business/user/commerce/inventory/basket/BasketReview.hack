// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\basket;

class BasketReview extends \java\lang\Object_ {
    public dynamic $items = null;
    public static bool $jci_BasketReview = false;

    public static function jclinit(): void {
        if (self::$jci_BasketReview) {
            return;
        }
        self::$jci_BasketReview = true;
    }

    public function initFields_BasketReview(): this {
        $this->items = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_BasketReview_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasketReview();
        return $this;
    }
    public function isValid_0(): dynamic {
        return true;
    }
    public function addItem_1(dynamic $item): void {
        $this->items->add_1($item);
    }
    public function getItems_0(): dynamic {
        return $this->items;
    }
    public function removeItem_1(dynamic $id): void {
        $itemArray = $this->items->toArray_0();
        $size = \JR::alen($itemArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $item = $itemArray->a[$index];
            if ((\JS::compareTo_1($item->getId_0(), $id) == 0)) {
                $this->items->remove_1($item);
            }
        }
    }
    public function adjustItem_2(dynamic $id, dynamic $num): void {
        $itemArray = $this->items->toArray_0();
        $size = \JR::alen($itemArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $item = $itemArray->a[$index];
            if ((\JS::compareTo_1($item->getId_0(), $id) == 0)) {
                $item->setNumber_1($num);
            }
        }
    }
    public function getTotalWeight_0(): dynamic {
        $weightFloat = 0.0;
        $itemArray = $this->items->toArray_0();
        $size = \JR::alen($itemArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $item = $itemArray->a[$index];
            $weightFloat = \JR::f32($weightFloat + \JN::floatValue_0(\JR::box('Float', $item->getWeight_0())));
        }
        return \JN::toString_0(\JR::box('Float', $weightFloat));
    }
    public function getNumberOfItems_0(): dynamic {
        return \JR::box('Integer', $this->items->size_0());
    }
    public function getIds_0(): dynamic {
        $idSet = (new \java\util\HashSet())->jinit_HashSet_0();
        $itemArray = $this->items->toArray_0();
        $size = \JR::alen($itemArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $item = $itemArray->a[$index];
            $idSet->add_1($item->getId_0());
        }
        return $idSet;
    }
    public function getNumberOf_1(dynamic $id): dynamic {
        $itemArray = $this->items->toArray_0();
        $size = \JR::alen($itemArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $item = $itemArray->a[$index];
            if ((\JS::compareTo_1($item->getId_0(), $id) == 0)) {
                return \JR::box('Integer', $item->getNumber_0());
            }
        }
        return \JR::box('Integer', 0);
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $node = $document->createElement_1(\org\allbinary\business\user\commerce\inventory\basket\BasketData::$BASKET);
        $itemArray = $this->items->toArray_0();
        $size = \JR::alen($itemArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $item = $itemArray->a[$index];
            $node->appendChild_1((new \org\allbinary\business\user\commerce\inventory\item\ItemView())->jinit_ItemView_2($item, (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0())->toXmlNode_1($document));
        }
        return $node;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasketReview(): void {
    \org\allbinary\business\user\commerce\inventory\basket\BasketReview::jclinit();
}

