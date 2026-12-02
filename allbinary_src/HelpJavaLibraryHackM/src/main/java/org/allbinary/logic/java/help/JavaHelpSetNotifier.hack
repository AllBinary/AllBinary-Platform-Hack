// Generated Code Do Not Modify
namespace org\allbinary\logic\java\help;

class JavaHelpSetNotifier extends \java\lang\Object_ {
    public static bool $jci_JavaHelpSetNotifier = false;
    public static dynamic $vector = null;

    public static function jclinit(): void {
        if (self::$jci_JavaHelpSetNotifier) {
            return;
        }
        self::$jci_JavaHelpSetNotifier = true;
        self::$vector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
    }

    public function initFields_JavaHelpSetNotifier(): this {
        return $this;
    }
    public function jinit_JavaHelpSetNotifier_0(): this {
        $this->jinit_Object_0();
        $this->initFields_JavaHelpSetNotifier();
        return $this;
    }
    public static function get_0(): dynamic {
        return self::$vector;
    }
    public static function isNotified_1(dynamic $helpSet): bool {
        $isNotified = false;
        $url = $helpSet->getHelpSetURL_0();
        $size = self::$vector->size_0();
        $urlArray = self::$vector->toArray_0();
        $i = 0;
        for (; ($i < $size); $i = \JR::i32($i + 1)) {
            $nextURL = $urlArray->a[$i];
            if ((\JS::compareTo_1($url->toString_0(), $nextURL->toString_0()) == 0)) {
                $isNotified = true;
            }
        }
        self::$vector->add_1($url);
        return $isNotified;
    }
}

<<__DynamicallyCallable>>
function jclinit_JavaHelpSetNotifier(): void {
    \org\allbinary\logic\java\help\JavaHelpSetNotifier::jclinit();
}

