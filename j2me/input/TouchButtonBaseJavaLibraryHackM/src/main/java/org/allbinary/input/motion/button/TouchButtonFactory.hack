// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonFactory extends \java\lang\Object_ {
    public dynamic $LIST = null;
    public dynamic $list = null;
    public dynamic $savedList = null;
    public bool $saved = false;
    public static bool $jci_TouchButtonFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonFactory) {
            return;
        }
        self::$jci_TouchButtonFactory = true;
        self::$SINGLETON = (new \org\allbinary\input\motion\button\TouchButtonFactory())->jinit_TouchButtonFactory_0();
    }

    public function initFields_TouchButtonFactory(): this {
        $this->LIST = \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0();
        $this->list = $this->LIST;
        $this->savedList = $this->LIST;
        $this->saved = false;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_TouchButtonFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TouchButtonFactory();
        return $this;
    }
    public function defaultList_0(): void {
        $this->list = $this->LIST;
        $this->toggle_2(false, $this->LIST);
    }
    public function toggle_2(bool $save, dynamic $list): void {
        if ((!\JR::same($list, \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0()))) {
            $this->savedList = $list;
            if ((!$this->saved)) {
                $this->list = $this->savedList;
            }
        } else {
            if ($save) {
                if ((!$this->saved)) {
                    $this->saved = true;
                    $this->savedList = $this->list;
                    $this->list = $this->LIST;
                } else {
                }
            } else {
                $this->list = $this->savedList;
                $this->saved = false;
            }
        }
    }
    public function setList_1(dynamic $list): void {
        if (($list === null)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Null List'));
        }
        $this->list = $list;
    }
    public function getList_0(): dynamic {
        return $this->list;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonFactory(): void {
    \org\allbinary\input\motion\button\TouchButtonFactory::jclinit();
}

