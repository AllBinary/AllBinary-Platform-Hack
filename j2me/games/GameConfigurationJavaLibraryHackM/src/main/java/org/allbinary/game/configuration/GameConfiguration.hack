// Generated Code Do Not Modify
namespace org\allbinary\game\configuration;

class GameConfiguration extends \java\lang\Object_ {
    public dynamic $name = null;
    public dynamic $defaultValue = null;
    public dynamic $value = null;
    public dynamic $minValue = null;
    public dynamic $maxValue = null;
    public dynamic $modifiable = null;
    public static bool $jci_GameConfiguration = false;
    public static dynamic $MIN_VALUE = null;

    public static function jclinit(): void {
        if (self::$jci_GameConfiguration) {
            return;
        }
        self::$jci_GameConfiguration = true;
        self::$MIN_VALUE = \JR::box('Integer', \java\lang\Integer::$MIN_VALUE);
    }

    public function initFields_GameConfiguration(): this {
        $this->name = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->defaultValue = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(0);
        $this->value = self::$MIN_VALUE;
        $this->minValue = $this->defaultValue;
        $this->maxValue = $this->defaultValue;
        $this->modifiable = \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->TRUE;
        return $this;
    }
    public function jinit_GameConfiguration_4(dynamic $name, dynamic $defaultValue, dynamic $minValue, dynamic $maxValue): this {
        $this->jinit_Object_0();
        $this->initFields_GameConfiguration();
        $this->setName_1($name);
        $this->setDefaultValue_1($defaultValue);
        $this->value = $this->getDefaultValue_0();
        $this->setMinValue_1($minValue);
        $this->setMaxValue_1($maxValue);
        \org\allbinary\game\configuration\GameConfigurationSingleton::getInstance_0()->getHashtable_0()->put_2($this->getName_0(), $this);
        return $this;
    }
    public function setValue_1(dynamic $value): void {
        if (($this->value !== $value)) {
            $oldValue = $this->value;
            $this->value = $value;
            \org\allbinary\game\configuration\event\GameFeatureEventHandler::getInstance_0()->fireEvent_1((new \org\allbinary\game\configuration\event\GameFeatureEvent())->jinit_GameFeatureEvent_2($this, (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->name)->append_1(' value: from: ')->appendint_1(\JN::intValue_0($oldValue))->append_1(' to ')->appendint_1(\JN::intValue_0($this->value))->toString_0()));
        }
    }
    public function getValue_0(): dynamic {
        return $this->value;
    }
    public function setMaxValue_1(dynamic $maxValue): void {
        $this->maxValue = $maxValue;
    }
    public function getMaxValue_0(): dynamic {
        return $this->maxValue;
    }
    public function setMinValue_1(dynamic $minValue): void {
        $this->minValue = $minValue;
    }
    public function getMinValue_0(): dynamic {
        return $this->minValue;
    }
    public function setName_1(dynamic $name): void {
        $this->name = $name;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function setDefaultValue_1(dynamic $defaultValue): void {
        $this->defaultValue = $defaultValue;
    }
    public function getDefaultValue_0(): dynamic {
        return $this->defaultValue;
    }
    public function setDefault_0(): void {
        $this->setValue_1($this->getDefaultValue_0());
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('Name: ');
        $stringBuffer->append_1($this->name);
        $stringBuffer->append_1(' Min: ');
        $stringBuffer->appendint_1(\JN::intValue_0($this->getMinValue_0()));
        $stringBuffer->append_1(' Max: ');
        $stringBuffer->appendint_1(\JN::intValue_0($this->getMaxValue_0()));
        $stringBuffer->append_1(' Value: ');
        $stringBuffer->appendint_1(\JN::intValue_0($this->getValue_0()));
        $stringBuffer->append_1(' Default: ');
        $stringBuffer->appendint_1(\JN::intValue_0($this->getDefaultValue_0()));
        $stringBuffer->append_1(' Modifiable: ');
        $stringBuffer->appendboolean_1(\JN::booleanValue_0($this->isModifiable_0()));
        return $stringBuffer->toString_0();
    }
    public function setModifiable_1(dynamic $modifiable): void {
        $this->modifiable = $modifiable;
    }
    public function isModifiable_0(): dynamic {
        return $this->modifiable;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameConfiguration(): void {
    \org\allbinary\game\configuration\GameConfiguration::jclinit();
}

