// Generated Code Do Not Modify
namespace org\allbinary\game\layer\identification;

class GroupLayerManagerListener extends \org\allbinary\layer\event\LayerManagerEventListener {
    public dynamic $logUtil = null;
    public dynamic $list = null;
    public static bool $jci_GroupLayerManagerListener = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_GroupLayerManagerListener) {
            return;
        }
        self::$jci_GroupLayerManagerListener = true;
        self::$SINGLETON = (new \org\allbinary\game\layer\identification\GroupLayerManagerListener())->jinit_GroupLayerManagerListener_0();
    }

    public function initFields_GroupLayerManagerListener(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_GroupLayerManagerListener_0(): this {
        $this->jinit_LayerManagerEventListener_0();
        $this->initFields_GroupLayerManagerListener();
        \org\allbinary\layer\event\LayerManagerEventHandler::getInstance_0()->addListener_1($this);
        return $this;
    }
    public function clear_0(): void {
        $groupList = \JR::nul();
        $size = $this->list->size_0();
        $index = \JR::i32($size - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $groupList = $this->list->objectArray->a[$index];
            $groupList->clear_0();
        }
    }
    public function getGroupSizeFromInterface_1(dynamic $groupInterfaceCompositeInterface): int {
        $groupInterfaceArray = $groupInterfaceCompositeInterface->getGroupInterface_0();
        return $this->getGroupSize_1($groupInterfaceArray->a[0]);
    }
    public function getGroupSize_1(dynamic $groupInterface): int {
        $id = $groupInterface->getGroupId_0();
        return $this->getGroupSizeById_1($id);
    }
    public function getList_1(dynamic $groupInterface): dynamic {
        $id = $groupInterface->getGroupId_0();
        return $this->getListById_1($id);
    }
    public function getListById_1(int $groupId): dynamic {
        $groupList = $this->list->objectArray->a[$groupId];
        return $groupList;
    }
    public function getGroupSizeById_1(int $groupId): int {
        $groupList = $this->list->objectArray->a[$groupId];
        $size = $groupList->size_0();
        return $size;
    }
    public function areAllOtherGroupsEmpty_1(dynamic $groupInterface): bool {
        $id = $groupInterface->getGroupId_0();
        $size = $this->list->size_0();
        $index = \JR::i32($size - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            if (($id != $index)) {
                $groupSize = $this->getGroupSizeById_1($index);
                if (($groupSize != 0)) {
                    $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Group Size: ')->appendint_1($groupSize)->toString_0(), $this, 'areAllOtherGroupsEmpty');
                    return false;
                }
            }
        }
        return true;
    }
    public function isIdInList_2(int $id, dynamic $excludeGroupList): bool {
        $size = $excludeGroupList->size_0();
        $groupInterfaceArray = \JR::nul();
        $groupInterface = \JR::nul();
        $groupId = 0;
        $index = \JR::i32($size - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $groupInterfaceArray = $excludeGroupList->objectArray->a[$index];
            $size2 = \JR::alen($groupInterfaceArray);
            $index2 = 0;
            for (; ($index2 < $size2); $index2 = \JR::i32($index2 + 1)) {
                $groupInterface = $groupInterfaceArray->a[$index2];
                $groupId = $groupInterface->getGroupId_0();
                if (($groupId == $id)) {
                    return true;
                }
            }
        }
        return false;
    }
    public function areAllOtherGroupsLessThan_2(dynamic $excludeGroupList, int $maxSize): bool {
        $size = $this->list->size_0();
        $index = \JR::i32($size - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            if ((!$this->isIdInList_2($index, $excludeGroupList))) {
                $groupSize = $this->getGroupSizeById_1($index);
                if (($groupSize >= $maxSize)) {
                    return false;
                }
            }
        }
        return true;
    }
    public function init_1(int $total): void {
        while (($this->list->size_0() <= \JR::i32($total + 1))) {
            $this->list->add_1((new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0());
        }
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onCreateLayerManagerEvent_1(dynamic $layerManagerEvent): void {
        $layerInterface = $layerManagerEvent->getLayerInterface_0();
        $groupInterfaceArray = $layerInterface->getGroupInterface_0();
        $size = \JR::alen($groupInterfaceArray);
        $id = 0;
        $groupList = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $id = $groupInterfaceArray->a[$index]->getGroupId_0();
            $groupList = $this->list->objectArray->a[$id];
            if (($groupList === null)) {
                $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('id: ')->appendint_1($id)->toString_0(), $this, 'onCreateLayerManagerEvent');
            }
            if ((!$groupList->contains_1($layerInterface))) {
                $groupList->add_1($layerInterface);
            } else {
            }
        }
    }
    public function onDeleteLayerManagerEvent_1(dynamic $layerManagerEvent): void {
        $layerInterface = $layerManagerEvent->getLayerInterface_0();
        $groupInterfaceArray = $layerInterface->getGroupInterface_0();
        $size = \JR::alen($groupInterfaceArray);
        $id = 0;
        $groupList = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $id = $groupInterfaceArray->a[$index]->getGroupId_0();
            $groupList = $this->list->objectArray->a[$id];
            $groupList->remove_1($layerInterface);
        }
    }
    public function log_0(): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $GROUP = 'Group: ';
        $SPACE = \org\allbinary\string\CommonSeps::getInstance_0()->SPACE;
        $TOTAL_LABEL = \org\allbinary\string\CommonLabels::getInstance_0()->TOTAL_LABEL;
        $size = $this->list->size_0();
        $index = \JR::i32($size - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $groupList = $this->list->objectArray->a[$index];
            $stringBuffer->append_1($GROUP);
            $stringBuffer->appendint_1($index);
            $stringBuffer->append_1($SPACE);
            $stringBuffer->append_1($TOTAL_LABEL);
            $stringBuffer->appendint_1($groupList->size_0());
            $stringBuffer->append_1($SPACE);
        }
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'log');
    }
}

<<__DynamicallyCallable>>
function jclinit_GroupLayerManagerListener(): void {
    \org\allbinary\game\layer\identification\GroupLayerManagerListener::jclinit();
}

