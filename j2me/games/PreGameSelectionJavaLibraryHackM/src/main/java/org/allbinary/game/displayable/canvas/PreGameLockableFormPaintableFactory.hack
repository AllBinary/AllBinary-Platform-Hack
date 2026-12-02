// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class PreGameLockableFormPaintableFactory extends \org\allbinary\graphics\form\ItemPaintableFactory {
    public int $lockedIndex = 0;
    public static bool $jci_PreGameLockableFormPaintableFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PreGameLockableFormPaintableFactory) {
            return;
        }
        self::$jci_PreGameLockableFormPaintableFactory = true;
    }

    public function initFields_PreGameLockableFormPaintableFactory(): this {
        return $this;
    }
    public function jinit_PreGameLockableFormPaintableFactory_1(int $lockedIndex): this {
        $this->jinit_ItemPaintableFactory_0();
        $this->initFields_PreGameLockableFormPaintableFactory();
        $this->lockedIndex = $lockedIndex;
        return $this;
    }
    public function getInstanceItemPaintable_1(dynamic $paintableForm): dynamic {
        return (new \org\allbinary\game\displayable\canvas\PreGameLockablePaintable())->jinit_PreGameLockablePaintable_2($paintableForm, $this->lockedIndex);
    }
}

<<__DynamicallyCallable>>
function jclinit_PreGameLockableFormPaintableFactory(): void {
    \org\allbinary\game\displayable\canvas\PreGameLockableFormPaintableFactory::jclinit();
}

