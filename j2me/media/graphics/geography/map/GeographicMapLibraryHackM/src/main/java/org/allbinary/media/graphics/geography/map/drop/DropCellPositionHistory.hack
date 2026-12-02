// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\drop;

class DropCellPositionHistory extends \java\lang\Object_ {
    public dynamic $cellPositionFactory = null;
    public dynamic $positionList = null;
    public dynamic $layerList = null;
    public static bool $jci_DropCellPositionHistory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_DropCellPositionHistory) {
            return;
        }
        self::$jci_DropCellPositionHistory = true;
        self::$SINGLETON = (new \org\allbinary\media\graphics\geography\map\drop\DropCellPositionHistory())->jinit_DropCellPositionHistory_0();
    }

    public function initFields_DropCellPositionHistory(): this {
        $this->cellPositionFactory = \org\allbinary\graphics\CellPositionFactory::getInstance_0();
        $this->positionList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->layerList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }

    public function jinit_DropCellPositionHistory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DropCellPositionHistory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function add_2(dynamic $cellPosition, dynamic $layerInterface): void {
        $this->positionList->add_1($cellPosition);
        $this->layerList->add_1($layerInterface);
    }
    public function addAll_2(dynamic $list, dynamic $layerInterface): void {
        $index = \JR::i32($list->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $this->add_2($list->get_1($index), $layerInterface);
        }
    }
    public function remove_1(dynamic $cellPosition): void {
        $index = $this->positionList->indexOf_1($cellPosition);
        if (($index >= 0)) {
            $this->positionList->removeAt_1($index);
            $this->layerList->removeAt_1($index);
        }
    }
    public function removeAll_1(dynamic $layerInterface): void {
        $index = 0;
        while (($index != -1)) {
            $index = $this->layerList->indexOf_1($layerInterface);
            if (($index >= 0)) {
                $this->positionList->removeAt_1($index);
                $this->layerList->removeAt_1($index);
            }
        }
    }
    public function clear_0(): void {
        $this->positionList->clear_0();
        $this->layerList->clear_0();
    }
    public function isCellPositionWithDrop_1(dynamic $cellPosition): bool {
        return $this->positionList->contains_1($cellPosition);
    }
    public function anyCellPositionWithDrop_1(dynamic $list): bool {
        $index = \JR::i32($list->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            if ($this->isCellPositionWithDrop_1($list->get_1($index))) {
                return true;
            }
        }
        return false;
    }
    public function getCellPositionWithDrop_1(dynamic $list): dynamic {
        $cellPosition = \JR::nul();
        $index = \JR::i32($list->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $cellPosition = $list->get_1($index);
            if ($this->isCellPositionWithDrop_1($cellPosition)) {
                return $cellPosition;
            }
        }
        return $this->cellPositionFactory->NONE;
    }
    public function getLayerInterface_1(dynamic $cellPosition): dynamic {
        $index = $this->positionList->indexOf_1($cellPosition);
        if (($index >= 0)) {
            return $this->layerList->get_1($index);
        } else {
            return \org\allbinary\layer\AllBinaryLayer::$NULL_ALLBINARY_LAYER;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DropCellPositionHistory(): void {
    \org\allbinary\media\graphics\geography\map\drop\DropCellPositionHistory::jclinit();
}

