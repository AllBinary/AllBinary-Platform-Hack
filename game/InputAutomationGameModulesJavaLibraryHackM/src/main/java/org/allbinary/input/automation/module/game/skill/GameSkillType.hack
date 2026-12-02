// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\game\skill;

class GameSkillType extends \java\lang\Object_ {
    public dynamic $SPELL_GAME_SKILL_TYPE = null;
    public dynamic $name = null;
    public static bool $jci_GameSkillType = false;
    public static dynamic $MANA = null;
    public static dynamic $REPLENISH = null;
    public static dynamic $TIMED = null;
    public static dynamic $ATTACK = null;
    public static dynamic $TRANSPORT = null;

    public static function jclinit(): void {
        if (self::$jci_GameSkillType) {
            return;
        }
        self::$jci_GameSkillType = true;
        self::$MANA = (new \org\allbinary\input\automation\module\game\skill\GameSkillType())->jinit_GameSkillType_1('Mana');
        self::$REPLENISH = (new \org\allbinary\input\automation\module\game\skill\GameSkillType())->jinit_GameSkillType_1('Replenish');
        self::$TIMED = (new \org\allbinary\input\automation\module\game\skill\GameSkillType())->jinit_GameSkillType_1('Timed');
        self::$ATTACK = (new \org\allbinary\input\automation\module\game\skill\GameSkillType())->jinit_GameSkillType_1('Attack');
        self::$TRANSPORT = (new \org\allbinary\input\automation\module\game\skill\GameSkillType())->jinit_GameSkillType_1('Transport');
    }

    public function initFields_GameSkillType(): this {
        $this->SPELL_GAME_SKILL_TYPE = 'SpellGameSkillType: ';
        return $this;
    }
    public function jinit_GameSkillType_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_GameSkillType();
        $this->setName_1($name);
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function setName_1(dynamic $name): void {
        $this->name = $name;
    }
    public function toString_0(): dynamic {
        return (\JR::s($this->SPELL_GAME_SKILL_TYPE) . \JR::s($this->getName_0()));
    }
}

<<__DynamicallyCallable>>
function jclinit_GameSkillType(): void {
    \org\allbinary\input\automation\module\game\skill\GameSkillType::jclinit();
}

