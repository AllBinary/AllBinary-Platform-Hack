// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class ScrollSelectionFormNoneFactory extends \java\lang\Object_ {
    public static bool $jci_ScrollSelectionFormNoneFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ScrollSelectionFormNoneFactory) {
            return;
        }
        self::$jci_ScrollSelectionFormNoneFactory = true;
    }

    public function initFields_ScrollSelectionFormNoneFactory(): this {
        return $this;
    }

    public function jinit_ScrollSelectionFormNoneFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ScrollSelectionFormNoneFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return \org\allbinary\graphics\form\ScrollSelectionForm::getNullScrollSelectionFormHorizontal_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrollSelectionFormNoneFactory(): void {
    \org\allbinary\graphics\form\ScrollSelectionFormNoneFactory::jclinit();
}

