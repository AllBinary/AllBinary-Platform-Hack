// Generated Code Do Not Modify
namespace org\allbinary\graphics\color;

class BasicColorArrayIndexer extends \java\lang\Object_ {
    public dynamic $basicColorArray = null;
    public dynamic $circularIndexUtil = null;
    public static bool $jci_BasicColorArrayIndexer = false;

    public static function jclinit(): void {
        if (self::$jci_BasicColorArrayIndexer) {
            return;
        }
        self::$jci_BasicColorArrayIndexer = true;
    }

    public function initFields_BasicColorArrayIndexer(): this {
        return $this;
    }
    public function jinit_BasicColorArrayIndexer_1(dynamic $basicColorArray): this {
        $this->jinit_Object_0();
        $this->initFields_BasicColorArrayIndexer();
        $this->basicColorArray = $basicColorArray;
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1(\JR::alen($this->basicColorArray));
        return $this;
    }
    public function next_0(): void {
        $this->circularIndexUtil->next_0();
    }
    public function get_0(): dynamic {
        return $this->basicColorArray->a[$this->circularIndexUtil->getIndex_0()];
    }
    public function getBasicColorArray_0(): dynamic {
        return $this->basicColorArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicColorArrayIndexer(): void {
    \org\allbinary\graphics\color\BasicColorArrayIndexer::jclinit();
}

