// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class J2MEGameInputMapping extends \org\allbinary\game\input\mapping\PersistentInputMapping {
    public static bool $jci_J2MEGameInputMapping = false;

    public static function jclinit(): void {
        if (self::$jci_J2MEGameInputMapping) {
            return;
        }
        self::$jci_J2MEGameInputMapping = true;
    }

    public function initFields_J2MEGameInputMapping(): this {
        return $this;
    }
    public function jinit_J2MEGameInputMapping_0(): this {
        $this->jinit_PersistentInputMapping_1(\org\allbinary\game\configuration\persistance\GamePersistanceStrings::getInstance_0()->SAVED_INPUT_CONFIGURATION_RECORD_ID);
        $this->initFields_J2MEGameInputMapping();
        return $this;
    }
    public function init_1(dynamic $abeClientInformation): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->INIT);
        \org\allbinary\game\input\J2MEKeyFactory::getInstance_0()->init_0();
        parent::init_1($abeClientInformation);
        if ((($this->getTotalMapped_0() == 0) || $this->isDefaultNew_0())) {
            $this->getInputMapping_0()->addMapping_1($this->getDefault_0());
            $this->save_1($abeClientInformation);
        }
    }
    public function isDelete_1(dynamic $input): bool {
        if ((\JR::same($input, \org\allbinary\game\input\GameKeyFactory::getInstance_0()->GAME_D))) {
            return true;
        } else {
            return false;
        }
    }
    public function isSystemInput_1(dynamic $input): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_J2MEGameInputMapping(): void {
    \org\allbinary\game\input\J2MEGameInputMapping::jclinit();
}

