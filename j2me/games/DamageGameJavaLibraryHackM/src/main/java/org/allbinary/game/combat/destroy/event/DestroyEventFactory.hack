// Generated Code Do Not Modify
namespace org\allbinary\game\combat\destroy\event;

class DestroyEventFactory extends \java\lang\Object_ implements \org\allbinary\logic\util\event\AllBinaryEventObjectFactoryInterface {
    public dynamic $combatGameCanvas = null;
    public static bool $jci_DestroyEventFactory = false;

    public static function jclinit(): void {
        if (self::$jci_DestroyEventFactory) {
            return;
        }
        self::$jci_DestroyEventFactory = true;
    }

    public function initFields_DestroyEventFactory(): this {
        return $this;
    }
    public function jinit_DestroyEventFactory_1(dynamic $combatGameCanvas): this {
        $this->jinit_Object_0();
        $this->initFields_DestroyEventFactory();
        $this->combatGameCanvas = $combatGameCanvas;
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\game\combat\destroy\event\DestroyedEvent())->jinit_DestroyedEvent_1($this->combatGameCanvas);
    }
}

<<__DynamicallyCallable>>
function jclinit_DestroyEventFactory(): void {
    \org\allbinary\game\combat\destroy\event\DestroyEventFactory::jclinit();
}

