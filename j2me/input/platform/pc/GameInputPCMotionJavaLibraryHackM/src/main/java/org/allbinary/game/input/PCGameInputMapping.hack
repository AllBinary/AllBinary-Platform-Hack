// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class PCGameInputMapping extends \org\allbinary\game\input\mapping\PersistentInputMapping {
    public static bool $jci_PCGameInputMapping = false;

    public static function jclinit(): void {
        if (self::$jci_PCGameInputMapping) {
            return;
        }
        self::$jci_PCGameInputMapping = true;
    }

    public function initFields_PCGameInputMapping(): this {
        return $this;
    }
    public function jinit_PCGameInputMapping_0(): this {
        $this->jinit_PersistentInputMapping_1(\org\allbinary\game\configuration\persistance\GamePersistanceStrings::getInstance_0()->SAVED_INPUT_CONFIGURATION_RECORD_ID);
        $this->initFields_PCGameInputMapping();
        return $this;
    }
    public function init_1(dynamic $abeClientInformation): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->INIT);
        \org\allbinary\game\input\PCKeyFactory::getInstance_0();
        \org\allbinary\input\motion\gesture\TouchMotionGestureFactory::getInstance_0();
        \org\allbinary\input\motion\gesture\TrackballMotionGestureFactory::getInstance_0();
        \org\allbinary\input\motion\button\BasicTouchInputFactory::getInstance_0();
        parent::init_1($abeClientInformation);
        if ((($this->getTotalMapped_0() == 0) || $this->isDefaultNew_0())) {
            $this->getInputMapping_0()->addMapping_1($this->getDefault_0());
            $this->save_1($abeClientInformation);
        }
    }
    public function isDelete_1(dynamic $input): bool {
        if ((\JR::same($input, \org\allbinary\game\input\PCKeyFactory::getInstance_0()->DEL))) {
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
function jclinit_PCGameInputMapping(): void {
    \org\allbinary\game\input\PCGameInputMapping::jclinit();
}

