// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class GameFeatureUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $tsUtil = null;
    public dynamic $enumerationUtil = null;
    public dynamic $ON_GAME_FEATURE_CHANGE = null;
    public dynamic $GAME_FEATURE_CHANGED = null;
    public static bool $jci_GameFeatureUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameFeatureUtil) {
            return;
        }
        self::$jci_GameFeatureUtil = true;
        self::$instance = (new \org\allbinary\game\configuration\feature\GameFeatureUtil())->jinit_GameFeatureUtil_0();
    }

    public function initFields_GameFeatureUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->tsUtil = \org\allbinary\TsUtil::getInstance_0();
        $this->enumerationUtil = \org\allbinary\util\EnumerationUtil::getInstance_0();
        $this->ON_GAME_FEATURE_CHANGE = 'onGameFeatureChange';
        $this->GAME_FEATURE_CHANGED = 'Game Feature Changed: ';
        return $this;
    }

    public function jinit_GameFeatureUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameFeatureUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setDefault_1(dynamic $choiceGroup): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $METHOD_NAME = 'setDefault';
        $SELECTED_ARRAY_RETURN = 'selectedArray_return[';
        $SELECTED_SEP = '] = ';
        $selectedArray_return = \JR::newArray($choiceGroup->size_0(), false);
        $total = $choiceGroup->getSelectedFlags_1($selectedArray_return);
        $stringBuffer->append_1('Multiple Total Choices: ');
        $stringBuffer->appendint_1($total);
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $METHOD_NAME);
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        $index = 0;
        for (; ($index < \JR::alen($selectedArray_return)); $index = \JR::i32($index + 1)) {
            $isSelected = $selectedArray_return->a[$index];
            $stringBuffer->delete_2(0, $stringBuffer->length_0());
            $stringBuffer->append_1($SELECTED_ARRAY_RETURN);
            $stringBuffer->appendint_1($index);
            $stringBuffer->append_1($SELECTED_SEP);
            $stringBuffer->appendboolean_1($isSelected);
            $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $METHOD_NAME);
            $selectedChoiceLabel = $choiceGroup->getString_1($index);
            $gameFeature = \org\allbinary\game\configuration\feature\Feature::getInstance_1($selectedChoiceLabel);
            if ($features->isDefault_1($gameFeature)) {
                $features->add_1($gameFeature);
                $choiceGroup->setSelectedIndex_2($index, true);
            } else {
                $features->remove_1($gameFeature);
                $choiceGroup->setSelectedIndex_2($index, false);
            }
        }
    }
    public function updateMultiple_1(dynamic $choiceGroup): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $METHOD_NAME = 'updateMultiple';
        $SELECTED_ARRAY_RETURN = 'selectedArray_return[';
        $SELECTED_SEP = '] = ';
        $selectedArray_return = \JR::newArray($choiceGroup->size_0(), false);
        $total = $choiceGroup->getSelectedFlags_1($selectedArray_return);
        $stringBuffer->append_1('Multiple Total Choices: ');
        $stringBuffer->appendint_1($total);
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $METHOD_NAME);
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        $index = 0;
        for (; ($index < \JR::alen($selectedArray_return)); $index = \JR::i32($index + 1)) {
            $isSelected = $selectedArray_return->a[$index];
            $stringBuffer->delete_2(0, $stringBuffer->length_0());
            $stringBuffer->append_1($SELECTED_ARRAY_RETURN);
            $stringBuffer->appendint_1($index);
            $stringBuffer->append_1($SELECTED_SEP);
            $stringBuffer->appendboolean_1($isSelected);
            $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $METHOD_NAME);
            $selectedChoiceLabel = $choiceGroup->getString_1($index);
            $gameFeature = \org\allbinary\game\configuration\feature\Feature::getInstance_1($selectedChoiceLabel);
            if (((!$isSelected) && $features->isFeature_1($gameFeature))) {
                $features->remove_1($gameFeature);
            } else if (($isSelected && (!$features->isFeature_1($gameFeature)))) {
                $features->add_1($gameFeature);
            }
        }
    }
    public function updateExclusiveForChoiceGroup_1(dynamic $choiceGroup): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $METHOD_NAME = 'updateExclusive';
        $SELECTED_ARRAY_RETURN = 'selectedArray_return[';
        $SELECTED_SEP = '] = ';
        $selectedArray_return = \JR::newArray($choiceGroup->size_0(), false);
        $total = $choiceGroup->getSelectedFlags_1($selectedArray_return);
        $stringBuffer->append_1('Exclusive Total Choices: 1==');
        $stringBuffer->appendint_1($total);
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $METHOD_NAME);
        $index = 0;
        for (; ($index < \JR::alen($selectedArray_return)); $index = \JR::i32($index + 1)) {
            $isSelected = $selectedArray_return->a[$index];
            $stringBuffer->delete_2(0, $stringBuffer->length_0());
            $stringBuffer->append_1($SELECTED_ARRAY_RETURN);
            $stringBuffer->appendint_1($index);
            $stringBuffer->append_1($SELECTED_SEP);
            $stringBuffer->appendboolean_1($isSelected);
            $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $METHOD_NAME);
            if ($isSelected) {
                $selectedChoiceLabel = $choiceGroup->getString_1($index);
                $this->updateExclusive_1($selectedChoiceLabel);
            }
        }
    }
    public function isExclusive_1(dynamic $itemLabel): bool {
        $enumeration = \org\allbinary\game\configuration\feature\GameFeatureChoiceGroups::getExclusiveInstance_0()->get_0()->keys_0();
        $name = \JR::nul();
        while ($this->enumerationUtil->hasMoreElements_1($enumeration)) {
            $name = $this->enumerationUtil->nextElement_1($enumeration);
            if (($this->tsUtil->compareTo_2($itemLabel, $name) == 0)) {
                return true;
            }
        }
        return false;
    }
    public function updateExclusive_1(dynamic $selectedChoiceLabel): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->ITEM_LABEL)->append_1($selectedChoiceLabel)->toString_0(), $this, 'updateExclusive');
        $gameFeature = \org\allbinary\game\configuration\feature\Feature::getInstance_1($selectedChoiceLabel);
        $hashtable = \org\allbinary\game\configuration\feature\GameFeatureChoiceGroups::getExclusiveInstance_0()->get_0();
        $objectArray = \org\allbinary\util\HashtableUtil::getInstance_0()->getKeysAsArray_1($hashtable);
        $basicArrayList = \JR::nul();
        $anyType = \JR::nul();
        $size = \JR::alen($objectArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $anyType = $objectArray->a[$index];
            $basicArrayList = $hashtable->get_1($anyType);
            $this->updateExclusiveList_2($gameFeature, $basicArrayList);
        }
    }
    public function updateExclusiveList_2(dynamic $gameFeature, dynamic $list): void {
        if ($list->contains_1($gameFeature)) {
            $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
            $addIndex = $list->indexOf_1($gameFeature);
            $size = $list->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                if (($addIndex != $index)) {
                    $features->remove_1($list->objectArray->a[$index]);
                } else {
                    $features->add_1($list->objectArray->a[$index]);
                }
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GameFeatureUtil(): void {
    \org\allbinary\game\configuration\feature\GameFeatureUtil::jclinit();
}

