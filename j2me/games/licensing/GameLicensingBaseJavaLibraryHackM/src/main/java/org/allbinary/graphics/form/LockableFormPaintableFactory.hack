// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class LockableFormPaintableFactory extends \org\allbinary\graphics\form\ItemPaintableFactory {
    public int $lockedIndex = 0;
    public static bool $jci_LockableFormPaintableFactory = false;

    public static function jclinit(): void {
        if (self::$jci_LockableFormPaintableFactory) {
            return;
        }
        self::$jci_LockableFormPaintableFactory = true;
    }

    public function initFields_LockableFormPaintableFactory(): this {
        return $this;
    }
    public function jinit_LockableFormPaintableFactory_1(int $lockedIndex): this {
        $this->jinit_ItemPaintableFactory_0();
        $this->initFields_LockableFormPaintableFactory();
        $this->lockedIndex = $lockedIndex;
        return $this;
    }
    public function getInstanceItemPaintable_1(dynamic $paintableForm): dynamic {
        return (new \org\allbinary\graphics\form\LockablePaintable())->jinit_LockablePaintable_1($this->lockedIndex);
    }
}

<<__DynamicallyCallable>>
function jclinit_LockableFormPaintableFactory(): void {
    \org\allbinary\graphics\form\LockableFormPaintableFactory::jclinit();
}

