// Generated Code Do Not Modify
namespace org\allbinary\game\identification;

class BasicGroupFactory extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $NO_SUCH_GROUP = null;
    public dynamic $GOOD = null;
    public dynamic $ENEMY = null;
    public dynamic $ENEMY_ON_LEVEL = null;
    public dynamic $NONE = null;
    public dynamic $GOOD_ARRAY = null;
    public dynamic $ENEMY_ARRAY = null;
    public dynamic $ENEMY_ON_LEVEL_ARRAY = null;
    public dynamic $NONE_ARRAY = null;
    public static bool $jci_BasicGroupFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BasicGroupFactory) {
            return;
        }
        self::$jci_BasicGroupFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_BasicGroupFactory(): this {
        $this->NAME = 'GROUP_NAME';
        $this->NO_SUCH_GROUP = 'No Such Group: ';
        $this->GOOD = (new \org\allbinary\game\identification\Group())->jinit_Group_2('Good Guys', \JR::i16(0));
        $this->ENEMY = (new \org\allbinary\game\identification\Group())->jinit_Group_2('Bad Guys', \JR::i16(1));
        $this->ENEMY_ON_LEVEL = (new \org\allbinary\game\identification\Group())->jinit_Group_2('Bad Guys on Level', \JR::i16(2));
        $this->NONE = (new \org\allbinary\game\identification\Group())->jinit_Group_2('Not On A Team', \JR::i16(3));
        $this->GOOD_ARRAY = \JR::arr(vec[$this->GOOD]);
        $this->ENEMY_ARRAY = \JR::arr(vec[$this->ENEMY]);
        $this->ENEMY_ON_LEVEL_ARRAY = \JR::arr(vec[$this->ENEMY, $this->ENEMY_ON_LEVEL]);
        $this->NONE_ARRAY = \JR::arr(vec[$this->NONE]);
        return $this;
    }

    public function jinit_BasicGroupFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicGroupFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\game\identification\BasicGroupFactory())->jinit_BasicGroupFactory_0();
        }
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGroupFactory(): void {
    \org\allbinary\game\identification\BasicGroupFactory::jclinit();
}

