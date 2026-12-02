// Generated Code Do Not Modify
namespace org\allbinary\game\displayable;

class GameLevelDisplayChangeEventListenersFactory extends \java\lang\Object_ {
    public dynamic $list = null;
    public static bool $jci_GameLevelDisplayChangeEventListenersFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameLevelDisplayChangeEventListenersFactory) {
            return;
        }
        self::$jci_GameLevelDisplayChangeEventListenersFactory = true;
        self::$instance = (new \org\allbinary\game\displayable\GameLevelDisplayChangeEventListenersFactory())->jinit_GameLevelDisplayChangeEventListenersFactory_0();
    }

    public function initFields_GameLevelDisplayChangeEventListenersFactory(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }

    public function jinit_GameLevelDisplayChangeEventListenersFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameLevelDisplayChangeEventListenersFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function add_1(dynamic $displayChangeEventListener): void {
        $this->list->add_1($displayChangeEventListener);
        \org\allbinary\graphics\displayable\event\DisplayChangeEventHandler::getInstance_0()->addListenerInterface_1($displayChangeEventListener);
    }
    public function clear_0(): void {
        $displayChangeEventHandler = \org\allbinary\graphics\displayable\event\DisplayChangeEventHandler::getInstance_0();
        $displayChangeEventListener = \JR::nul();
        $index = $this->list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $displayChangeEventListener = $this->list->objectArray->a[$index];
            $displayChangeEventHandler->removeListener_1($displayChangeEventListener);
        }
        $this->list->clear_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GameLevelDisplayChangeEventListenersFactory(): void {
    \org\allbinary\game\displayable\GameLevelDisplayChangeEventListenersFactory::jclinit();
}

