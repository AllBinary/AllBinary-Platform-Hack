// Generated Code Do Not Modify
namespace org\allbinary\game\identification;

class GroupCommonFactory extends \java\lang\Object_ {
    public dynamic $ID = null;
    public dynamic $GROUP_NAME_LABEL = null;
    public dynamic $ID_LABEL = null;
    public dynamic $ADDING_LABEL = null;
    public dynamic $TO_LABEL = null;
    public static bool $jci_GroupCommonFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GroupCommonFactory) {
            return;
        }
        self::$jci_GroupCommonFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_GroupCommonFactory(): this {
        $this->ID = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(10);
        $this->GROUP_NAME_LABEL = 'Group Name: ';
        $this->ID_LABEL = ' Id: ';
        $this->ADDING_LABEL = 'Adding: ';
        $this->TO_LABEL = ' to: ';
        return $this;
    }

    public function jinit_GroupCommonFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GroupCommonFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\game\identification\GroupCommonFactory())->jinit_GroupCommonFactory_0();
        }
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_GroupCommonFactory(): void {
    \org\allbinary\game\identification\GroupCommonFactory::jclinit();
}

