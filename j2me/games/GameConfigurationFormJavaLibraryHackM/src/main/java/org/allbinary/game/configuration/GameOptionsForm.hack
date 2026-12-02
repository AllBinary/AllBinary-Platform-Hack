// Generated Code Do Not Modify
namespace org\allbinary\game\configuration;

class GameOptionsForm extends \org\allbinary\graphics\displayable\screen\CommandForm {
    public dynamic $meUtil = null;
    public static bool $jci_GameOptionsForm = false;

    public static function jclinit(): void {
        if (self::$jci_GameOptionsForm) {
            return;
        }
        self::$jci_GameOptionsForm = true;
    }

    public function initFields_GameOptionsForm(): this {
        $this->meUtil = \org\allbinary\MIDPUtil::getInstance_0();
        return $this;
    }
    public function jinit_GameOptionsForm_4(dynamic $commandListener, dynamic $title, dynamic $backgrounBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_CommandForm_4($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
        $this->initFields_GameOptionsForm();
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        $this->addConfiguration_0();
        $gameFeatureFormUtil = \org\allbinary\game\configuration\feature\GameFeatureFormUtil::getInstance_0();
        $gameFeatureFormUtil->addChoiceGroup_3($this, \org\allbinary\game\configuration\feature\GameFeatureChoiceGroups::getExclusiveInstance_0()->get_0(), \javax\microedition\lcdui\Choice_jstatics::$EXCLUSIVE);
        $gameFeatureFormUtil->addChoiceGroup_3($this, \org\allbinary\game\configuration\feature\GameFeatureChoiceGroups::getMultipleInstance_0()->get_0(), \javax\microedition\lcdui\Choice_jstatics::$MULTIPLE);
        $this->initCommands_1($commandListener);
        $this->setItemStateListener_1((new \org\allbinary\game\configuration\feature\GameFeatureItemStateListener())->jinit_GameFeatureItemStateListener_1($this));
        $this->addTextFieldsIfSimulated_0();
        return $this;
    }
    public function closeClientInformation_1(dynamic $abeClientInformation): void {
        parent::close_0();
        $this->save_1($abeClientInformation);
    }
    public function addTextFieldsIfSimulated_0(): void {
        $key = \org\allbinary\input\gyro\OrientationData::getInstance_0()->ORIENTATION_SENSOR_INPUT;
        $hashtable = \org\allbinary\game\configuration\feature\GameFeatureChoiceGroups::getExclusiveInstance_0()->get_0();
        if (($hashtable !== null)) {
            $listCanBeNull = $hashtable->get_1($key);
            if (($listCanBeNull !== null)) {
                $list = $listCanBeNull;
                if ($list->contains_1(\org\allbinary\game\configuration\feature\SensorFeatureFactory::getInstance_0()->SIMULATED_ORIENTATION_SENSORS)) {
                    $this->addTextFields_0();
                }
            }
        }
    }
    public function addTextFields_0(): void {
        $hashtable = \org\allbinary\game\configuration\GameConfigurationTextInput::getHashtable_0();
        $size = $hashtable->size_0();
        $objectArray = \org\allbinary\util\HashtableUtil::getInstance_0()->getKeysAsArray_1($hashtable);
        $gameConfigurationTextInput = \JR::nul();
        $textField = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $gameConfigurationTextInput = $hashtable->get_1($objectArray->a[$index]);
            $textField = (new \javax\microedition\lcdui\TextField())->jinit_TextField_4($gameConfigurationTextInput->getLabel_0(), $gameConfigurationTextInput->getText_0(), 30, \javax\microedition\lcdui\TextField::$ANY);
            $this->meUtil->appendItem_2($this, $textField);
        }
    }
    public function addConfiguration_0(): void {
        $METHOD_NAME = 'addConfiguration';
        $NAME = 'Name: ';
        $list = \org\allbinary\game\configuration\GameConfigurationSingleton::getInstance_0()->getOptionsBasicArrayList_0();
        $GAUGE_CHANGE = \org\allbinary\graphics\displayable\command\MyCommandsFactory::getInstance_0()->GAUGE_CHANGE;
        $stringMaker = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $size = $list->size_0();
        $gameConfiguration = \JR::nul();
        $gauge = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $gameConfiguration = $list->objectArray->a[$index];
            $stringMaker->delete_2(0, $stringMaker->length_0());
            $this->logUtil->putF_3($stringMaker->append_1($NAME)->append_1($gameConfiguration->toString_0())->toString_0(), $this, $METHOD_NAME);
            $gauge = (new \org\allbinary\game\configuration\GameConfigurationGauge())->jinit_GameConfigurationGauge_1($gameConfiguration);
            $gauge->setDefaultCommand_1($GAUGE_CHANGE);
            $gauge->setItemCommandListener_1((new \org\allbinary\game\configuration\feature\GameFeatureItemCommandListener())->jinit_GameFeatureItemCommandListener_1($this));
            $this->meUtil->appendItem_2($this, $gauge);
        }
    }
    public function initCommands_1(dynamic $cmdListener): void {
        $gameCommandsFactory = \org\allbinary\game\commands\GameCommandsFactory::getInstance_0();
        $this->removeAllCommands_0();
        $this->addCommand_1($gameCommandsFactory->CLOSE_OPTIONS);
        $this->addCommand_1($gameCommandsFactory->DEFAULT_OPTIONS);
        $this->setCommandListener_1($cmdListener);
    }
    public function save_1(dynamic $abeClientInformation): void {
        $size = $this->size_0();
        $item = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $item = $this->get_1($index);
            if (($item is \org\allbinary\game\configuration\GameConfigurationGauge)) {
                \org\allbinary\game\configuration\GameConfigurationUtil::getInstance_0()->update_1($item);
            } else if (($item is \javax\microedition\lcdui\TextField)) {
                \org\allbinary\game\configuration\GameConfigurationTextInput::update_1($item);
            }
        }
        \org\allbinary\game\configuration\GameConfigurationUtil::getInstance_0()->updateCompetitionValue_0();
        $hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        $SCALE = \org\allbinary\game\configuration\GameConfigurationCentral::getInstance_0()->SCALE;
        $hashtable->put_2($SCALE->getName_0(), \java\lang\Integer::toString_1(\JV::intValue_0($SCALE->getValue_0())));
        $keyValuePersistance = \org\allbinary\game\configuration\persistance\GameConfigurationPersistanceSingleton::getInstance_0();
        $keyValuePersistance->clear_0();
        $keyValuePersistance->loadAll_1($abeClientInformation);
        $list = $keyValuePersistance->getIds_0();
        $keyValuePersistance->save_2($abeClientInformation, $hashtable);
        $size2 = $list->size_0();
        $integer = \JR::nul();
        $index = 0;
        for (; ($index < $size2); $index = \JR::i32($index + 1)) {
            $integer = $list->objectArray->a[$index];
            $keyValuePersistance->delete_2($abeClientInformation, \JN::intValue_0($integer));
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GameOptionsForm(): void {
    \org\allbinary\game\configuration\GameOptionsForm::jclinit();
}

