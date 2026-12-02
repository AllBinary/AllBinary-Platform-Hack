// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class Features extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $list = null;
    public dynamic $defaultList = null;
    public static bool $jci_Features = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_Features) {
            return;
        }
        self::$jci_Features = true;
        self::$SINGLETON = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_Features(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$SINGLETON, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$SINGLETON = (new \org\allbinary\game\configuration\feature\Features())->jinit_Features_0();
        }
        return self::$SINGLETON;
    }
    public function jinit_Features_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Features();
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->defaultList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->init_0();
        return $this;
    }
    public function addDefault_1(dynamic $gameFeature): void {
        $this->add_1($gameFeature);
        if ((!$this->defaultList->contains_1($gameFeature))) {
            $this->defaultList->add_1($gameFeature);
        }
    }
    public function add_1(dynamic $gameFeature): void {
        if ((!$this->list->contains_1($gameFeature))) {
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->START_LABEL)->append_1($gameFeature->toString_0())->toString_0(), $this, $this->commonStrings->ADD);
            $this->list->add_1($gameFeature);
            \org\allbinary\game\configuration\event\GameFeatureEventHandler::getInstance_0()->fireEvent_1((new \org\allbinary\game\configuration\event\GameFeatureEvent())->jinit_GameFeatureEvent_2($gameFeature, $gameFeature->toString_0()));
        }
    }
    public function removeDefault_1(dynamic $gameFeature): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->START_LABEL)->append_1($gameFeature->toString_0())->toString_0(), $this, 'removeDefault');
        $this->remove_1($gameFeature);
        $this->defaultList->remove_1($gameFeature);
    }
    public function remove_1(dynamic $gameFeature): void {
        if ($this->list->contains_1($gameFeature)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->REMOVE);
            $this->list->remove_1($gameFeature);
            \org\allbinary\game\configuration\event\GameFeatureEventHandler::getInstance_0()->fireEvent_1((new \org\allbinary\game\configuration\event\GameFeatureEvent())->jinit_GameFeatureEvent_2($gameFeature, $gameFeature->toString_0()));
        }
    }
    public function init_0(): void {
        try {
            $gameFeatureFactory = \org\allbinary\game\configuration\feature\GameFeatureFactory::getInstance_0();
            $inputFeatureFactory = \org\allbinary\game\configuration\feature\InputFeatureFactory::getInstance_0();
            $sensorFeatureFactory = \org\allbinary\game\configuration\feature\SensorFeatureFactory::getInstance_0();
            $touchFeatureFactory = \org\allbinary\game\configuration\feature\TouchFeatureFactory::getInstance_0();
            $this->addDefault_1($gameFeatureFactory->ARTIFICIAL_INTELLEGENCE_PROCESSOR);
            $this->addDefault_1($gameFeatureFactory->COLLIDABLE_INTERFACE_LAYER_PROCESSOR);
            $this->addDefault_1($gameFeatureFactory->GAME_INPUT_LAYER_PROCESSOR);
            $this->addDefault_1($gameFeatureFactory->TICKABLE_LAYER_PROCESSOR);
            $this->addDefault_1($inputFeatureFactory->MULTI_KEY_PRESS);
            $this->addDefault_1($inputFeatureFactory->REMOVE_DUPLICATE_KEY_PRESSES);
            $this->addDefault_1($gameFeatureFactory->SCREEN_SHAKE);
            $this->addDefault_1($gameFeatureFactory->POST_IMAGE_LOADING_MODIFICATION);
            $operatingSystemInterface = \org\allbinary\logic\system\os\OperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0();
            if ($operatingSystemInterface->isOverScan_0()) {
                $this->addDefault_1($sensorFeatureFactory->NO_ORIENTATION);
                $this->addDefault_1($touchFeatureFactory->HIDE_SCREEN_BUTTONS);
            } else {
                $this->addDefault_1($sensorFeatureFactory->ORIENTATION_SENSORS);
                $this->addDefault_1($touchFeatureFactory->AUTO_HIDE_SHOW_SCREEN_BUTTONS);
            }
            $this->addDefault_1($touchFeatureFactory->TOUCH_ENABLED);
            $this->addDefault_1(\org\allbinary\game\configuration\feature\MainFeatureFactory::getInstance_0()->FULL_SCREEN);
            $this->addDefault_1(\org\allbinary\game\configuration\feature\MainFeatureFactory::getInstance_0()->LOAD_ONDEMAND);
        } catch (\Throwable $jxN71030) {
            $jcN71030 = \JR::caught($jxN71030);
            if (($jcN71030 is \java\lang\Exception)) {
                $e = $jcN71030;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->INIT, $e);
            } else {
                throw $jxN71030;
            }
        }
    }
    public function isDefault_1(dynamic $gameFeature): bool {
        return $this->defaultList->contains_1($gameFeature);
    }
    public function isFeature_1(dynamic $gameFeature): bool {
        return $this->list->contains_1($gameFeature);
    }
    public function toggle_1(dynamic $gameFeature): void {
        if ($this->isFeature_1($gameFeature)) {
            $this->remove_1($gameFeature);
        } else {
            $this->add_1($gameFeature);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_Features(): void {
    \org\allbinary\game\configuration\feature\Features::jclinit();
}

