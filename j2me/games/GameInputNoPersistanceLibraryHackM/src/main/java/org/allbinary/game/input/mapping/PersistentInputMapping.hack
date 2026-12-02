// Generated Code Do Not Modify
namespace org\allbinary\game\input\mapping;

class PersistentInputMapping extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $enumerationUtil = null;
    public dynamic $inputMapping = null;
    public dynamic $inputMappingEventListenerInterface = null;
    public dynamic $inputPersistance = null;
    public dynamic $inputMappingEvent = null;
    public static bool $jci_PersistentInputMapping = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PersistentInputMapping) {
            return;
        }
        self::$jci_PersistentInputMapping = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_PersistentInputMapping(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->enumerationUtil = \org\allbinary\util\EnumerationUtil::getInstance_0();
        $this->inputMapping = (new \org\allbinary\game\input\mapping\InputToGameKeyMapping())->jinit_InputToGameKeyMapping_0();
        $this->inputMappingEventListenerInterface = \org\allbinary\game\input\mapping\event\NullInputMappingEventListener::$NULL_INPUT_MAPPING_EVENT_LISTENER;
        $this->inputMappingEvent = (new \org\allbinary\game\input\mapping\event\InputMappingEvent())->jinit_InputMappingEvent_1($this);
        return $this;
    }
    public static function getNullInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\game\input\mapping\PersistentInputMapping())->jinit_PersistentInputMapping_1(\org\allbinary\game\configuration\persistance\GamePersistanceStrings::getInstance_0()->SAVED_INPUT_CONFIGURATION_RECORD_ID);
        }
        return self::$instance;
    }
    public function jinit_PersistentInputMapping_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_PersistentInputMapping();
        $this->inputPersistance = (new \org\allbinary\game\input\InputPersistance())->jinit_InputPersistance_1($name);
        return $this;
    }
    public function getTotalMapped_0(): int {
        return $this->getInputMapping_0()->getHashtable_0()->size_0();
    }
    public function isDefaultNew_0(): bool {
        return false;
    }
    public function getDefault_0(): dynamic {
        return \org\allbinary\game\input\mapping\InputToGameKeyMapping::getNullInstance_0();
    }
    public function setDefault_1(dynamic $abeClientInformation): void {
        $this->getInputMapping_0()->removeAll_0();
        $this->getInputMapping_0()->addMapping_1($this->getDefault_0());
        $this->save_1($abeClientInformation);
    }
    public function update_1(dynamic $abeClientInformation): void {
        $this->inputPersistance->deleteAll_1($abeClientInformation);
        $this->save_1($abeClientInformation);
    }
    public function save_1(dynamic $abeClientInformation): void {
        $this->inputPersistance->save_2($abeClientInformation, $this->getInputMapping_0()->getHashtable_0());
        $this->inputMappingEvent->setInputToGameKeyMapping_1($this->getInputMapping_0());
        if (($this->getInputMappingEventListenerInterface_0() !== null)) {
            $this->getInputMappingEventListenerInterface_0()->onInputMappingEvent_1($this->inputMappingEvent);
        }
    }
    public function init_1(dynamic $abeClientInformation): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->INIT);
        try {
            $this->inputPersistance->loadAll_1($abeClientInformation);
        } catch (\Throwable $jxN71543) {
            $jcN71543 = \JR::caught($jxN71543);
            if (($jcN71543 is \java\lang\Exception)) {
                $e = $jcN71543;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->INIT, $e);
            $this->inputPersistance->deleteRecoreStore_1($abeClientInformation);
            $this->setDefault_1($abeClientInformation);
            $this->inputPersistance->loadAll_1($abeClientInformation);
            } else {
                throw $jxN71543;
            }
        }
        $list = $this->inputPersistance->getList_0();
        $totalMappedTo = 0;
        $size = $list->size_0();
        $hashtable = \JR::nul();
        $enumeration = \JR::nul();
        $mappedToInput = \JR::nul();
        $gameActionInput = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $hashtable = $list->objectArray->a[$index];
            $enumeration = $hashtable->keys_0();
            while ($this->enumerationUtil->hasMoreElements_1($enumeration)) {
                $mappedToInput = $this->enumerationUtil->nextElement_1($enumeration);
                $gameActionInput = $hashtable->get_1($mappedToInput);
                $totalMappedTo = \JR::i32($totalMappedTo + 1);
                $this->getInputMapping_0()->add_2($gameActionInput, $mappedToInput);
            }
        }
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('End - Total Loaded Keys Mapped: ');
        $stringBuffer->appendint_1($this->getTotalMapped_0());
        $stringBuffer->append_1(' to: ');
        $stringBuffer->appendint_1($totalMappedTo);
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->commonStrings->INIT);
    }
    public function setInputMappingEventListenerInterface_1(dynamic $inputMappingEventListenerInterface): void {
        $this->inputMappingEventListenerInterface = $inputMappingEventListenerInterface;
    }
    public function getInputMappingEventListenerInterface_0(): dynamic {
        return $this->inputMappingEventListenerInterface;
    }
    public function getInputMapping_0(): dynamic {
        return $this->inputMapping;
    }
    public function isDelete_1(dynamic $input): bool {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function isSystemInput_1(dynamic $input): bool {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
}

<<__DynamicallyCallable>>
function jclinit_PersistentInputMapping(): void {
    \org\allbinary\game\input\mapping\PersistentInputMapping::jclinit();
}

