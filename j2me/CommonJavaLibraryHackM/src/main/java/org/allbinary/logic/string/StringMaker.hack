// Generated Code Do Not Modify
namespace org\allbinary\logic\string;

class StringMaker extends \java\lang\Object_ {
    public dynamic $charArray = null;
    public int $currentLength = 0;
    public static bool $jci_StringMaker = false;

    public static function jclinit(): void {
        if (self::$jci_StringMaker) {
            return;
        }
        self::$jci_StringMaker = true;
    }

    public function initFields_StringMaker(): this {
        return $this;
    }
    public function jinit_StringMaker_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StringMaker();
        $this->charArray = \JR::newArray(20, 0);
        return $this;
    }
    public function append_1(dynamic $string): dynamic {
        $stringLength = \JS::length_0($string);
        $this->ensureCapacity_1(\JR::i32($this->currentLength + $stringLength));
        \JS::getChars_4($string, 0, $stringLength, $this->charArray, $this->currentLength);
        $this->currentLength = \JR::i32($this->currentLength + $stringLength);
        return $this;
    }
    public function appendchar_1(int $c): dynamic {
        $this->ensureCapacity_1(\JR::i32($this->currentLength + 1));
        $this->charArray->a[(() ==> { $jt = $this->currentLength; $this->currentLength = \JR::i32($jt + 1); return $jt; })()] = $c;
        return $this;
    }
    public function appendCharArray_3(dynamic $charArray, int $start, int $end): dynamic {
        $this->ensureCapacity_1(\JR::i32($this->currentLength + (\JR::i32($end - $start))));
        $index = $start;
        for (; ($index < $end); $index = \JR::i32($index + 1)) {
            $this->charArray->a[(() ==> { $jt = $this->currentLength; $this->currentLength = \JR::i32($jt + 1); return $jt; })()] = $charArray->a[$index];
        }
        return $this;
    }
    public function appendbyte_1(int $b): dynamic {
        $this->append_1(\java\lang\Integer::toString_1($b));
        return $this;
    }
    public function appendshort_1(int $b): dynamic {
        $this->append_1(\java\lang\Integer::toString_1($b));
        return $this;
    }
    public function appendint_1(int $i): dynamic {
        $this->append_1(\java\lang\Integer::toString_1($i));
        return $this;
    }
    public function appendlong_1(int $l): dynamic {
        $this->append_1(\java\lang\Long::toString_1($l));
        return $this;
    }
    public function appendfloat_1(num $f): dynamic {
        $this->append_1(\java\lang\Float_::toString_1($f));
        return $this;
    }
    public function appendboolean_1(bool $bool): dynamic {
        if ($bool) {
            $this->ensureCapacity_1(\JR::i32($this->currentLength + 4));
            $this->charArray->a[(() ==> { $jt = $this->currentLength; $this->currentLength = \JR::i32($jt + 1); return $jt; })()] = 116;
            $this->charArray->a[(() ==> { $jt = $this->currentLength; $this->currentLength = \JR::i32($jt + 1); return $jt; })()] = 114;
            $this->charArray->a[(() ==> { $jt = $this->currentLength; $this->currentLength = \JR::i32($jt + 1); return $jt; })()] = 117;
            $this->charArray->a[(() ==> { $jt = $this->currentLength; $this->currentLength = \JR::i32($jt + 1); return $jt; })()] = 101;
        } else {
            $this->ensureCapacity_1(\JR::i32($this->currentLength + 5));
            $this->charArray->a[(() ==> { $jt = $this->currentLength; $this->currentLength = \JR::i32($jt + 1); return $jt; })()] = 102;
            $this->charArray->a[(() ==> { $jt = $this->currentLength; $this->currentLength = \JR::i32($jt + 1); return $jt; })()] = 97;
            $this->charArray->a[(() ==> { $jt = $this->currentLength; $this->currentLength = \JR::i32($jt + 1); return $jt; })()] = 108;
            $this->charArray->a[(() ==> { $jt = $this->currentLength; $this->currentLength = \JR::i32($jt + 1); return $jt; })()] = 115;
            $this->charArray->a[(() ==> { $jt = $this->currentLength; $this->currentLength = \JR::i32($jt + 1); return $jt; })()] = 101;
        }
        return $this;
    }
    public function ensureCapacity_1(int $minSize): void {
        $oldCapacity = \JR::alen($this->charArray);
        if (($minSize > $oldCapacity)) {
            $newCapacity = \JR::i32($oldCapacity * 3);
            if (($newCapacity < $minSize)) {
                $newCapacity = $minSize;
            }
            $copy = \JR::newArray($newCapacity, 0);
            $min = $this->min_2(\JR::alen($this->charArray), $newCapacity);
            \java\lang\System::arraycopy_5($this->charArray, 0, $copy, 0, $min);
            $this->charArray = $copy;
        }
    }
    public function min_2(int $value, int $value2): int {
        return ((($value <= $value2)) ? $value : $value2);
    }
    public function delete_2(int $start, int $end): dynamic {
        $this->currentLength = \JR::i32($this->currentLength - (\JR::i32($end - $start)));
        return $this;
    }
    public function length_0(): int {
        return $this->currentLength;
    }
    public function toString_0(): dynamic {
        return \JR::newString($this->charArray, 0, $this->currentLength);
    }
}

<<__DynamicallyCallable>>
function jclinit_StringMaker(): void {
    \org\allbinary\logic\string\StringMaker::jclinit();
}

