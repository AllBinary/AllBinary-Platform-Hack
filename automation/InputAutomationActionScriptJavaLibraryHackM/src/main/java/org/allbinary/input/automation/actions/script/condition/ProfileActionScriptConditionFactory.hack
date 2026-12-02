// Generated Code Do Not Modify
namespace org\allbinary\input\automation\actions\script\condition;

class ProfileActionScriptConditionFactory extends \java\lang\Object_ {
    public static bool $jci_ProfileActionScriptConditionFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ProfileActionScriptConditionFactory) {
            return;
        }
        self::$jci_ProfileActionScriptConditionFactory = true;
    }

    public function initFields_ProfileActionScriptConditionFactory(): this {
        return $this;
    }
    public function jinit_ProfileActionScriptConditionFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ProfileActionScriptConditionFactory();
        return $this;
    }
    public static function getInstance_1(dynamic $node): dynamic {
        $profileActionScriptConditionInterface = \JR::nul();
        if ((\org\allbinary\data\tree\dom\DomSearchHelper::getNodeNoThrow_2(\org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::$NAME, $node->getChildNodes_0()) !== null)) {
            $profileActionScriptConditionInterface = (new \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptCondition())->jinit_ColorAtActionScriptCondition_1($node);
        } else if ((\org\allbinary\data\tree\dom\DomSearchHelper::getNodeNoThrow_2(\org\allbinary\input\automation\actions\script\condition\TimeIntervalActionScriptConditionData::$NAME, $node->getChildNodes_0()) !== null)) {
            $profileActionScriptConditionInterface = (new \org\allbinary\input\automation\actions\script\condition\TimeIntervalActionScriptCondition())->jinit_TimeIntervalActionScriptCondition_1($node);
        } else if ((\org\allbinary\data\tree\dom\DomSearchHelper::getNodeNoThrow_2(\org\allbinary\input\automation\actions\script\condition\AlwaysActionScriptConditionData::$NAME, $node->getChildNodes_0()) !== null)) {
            $profileActionScriptConditionInterface = (new \org\allbinary\input\automation\actions\script\condition\AlwaysActionScriptCondition())->jinit_AlwaysActionScriptCondition_1($node);
        }
        return $profileActionScriptConditionInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_ProfileActionScriptConditionFactory(): void {
    \org\allbinary\input\automation\actions\script\condition\ProfileActionScriptConditionFactory::jclinit();
}

