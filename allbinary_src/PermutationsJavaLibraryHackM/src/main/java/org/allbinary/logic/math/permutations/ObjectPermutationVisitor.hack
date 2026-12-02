// Generated Code Do Not Modify
namespace org\allbinary\logic\math\permutations;

class ObjectPermutationVisitor extends \org\allbinary\logic\util\visitor\Visitor {
    public dynamic $data = null;
    public dynamic $stringBuilder = null;
    public static bool $jci_ObjectPermutationVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_ObjectPermutationVisitor) {
            return;
        }
        self::$jci_ObjectPermutationVisitor = true;
    }

    public function initFields_ObjectPermutationVisitor(): this {
        $this->stringBuilder = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        return $this;
    }
    public function jinit_ObjectPermutationVisitor_1(dynamic $data): this {
        $this->jinit_Visitor_0();
        $this->initFields_ObjectPermutationVisitor();
        $this->data = $data;
        return $this;
    }
    public function visit_1(dynamic $anyType): dynamic {
        $this->stringBuilder->delete_2(0, $this->stringBuilder->length_0());
        $this->print_2($this->data, $this->stringBuilder);
        return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }
    public function print_1(dynamic $data): void {
        $stringBuilder = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $this->print_2($data, $stringBuilder);
    }
    public function print_2(dynamic $data, dynamic $stringBuilder): void {
        $tsUtil = \org\allbinary\TsUtil::getInstance_0();
        $size = \JR::alen($data);
        $i = 0;
        for (; ($i < $size); $i = \JR::i32($i + 1)) {
            $stringBuilder->appendint_1($tsUtil->hashCode_1($data->a[$i]));
            $stringBuilder->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE);
        }
        \java\lang\System::$out->println_1($stringBuilder->toString_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_ObjectPermutationVisitor(): void {
    \org\allbinary\logic\math\permutations\ObjectPermutationVisitor::jclinit();
}

