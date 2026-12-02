// Generated Code Do Not Modify
namespace org\allbinary\logic\java\byteutil;

class ByteUtil extends \java\lang\Object_ {
    public static bool $jci_ByteUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ByteUtil) {
            return;
        }
        self::$jci_ByteUtil = true;
        self::$instance = (new \org\allbinary\logic\java\byteutil\ByteUtil())->jinit_ByteUtil_0();
    }

    public function initFields_ByteUtil(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ByteUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ByteUtil();
        return $this;
    }
    public function xor_2(dynamic $array, int $mask): dynamic {
        $bytes = \JR::newArray(\JR::alen($array), 0);
        $size = \JR::alen($array);
        $index = 0;
        $currentByte = 0;
        while (($index < $size)) {
            $currentByte = $array->a[$index];
            $bytes->a[$index] = \JR::i8((($currentByte ^ $mask)));
            $index = \JR::i32($index + 1);
        }
        return $bytes;
    }
    public function not_1(dynamic $array): dynamic {
        $bytes = \JR::newArray(\JR::alen($array), 0);
        $size = \JR::alen($array);
        $index = 0;
        while (($index < $size)) {
            $bytes->a[$index] = \JR::i8((~$array->a[$index]));
            $index = \JR::i32($index + 1);
        }
        return $bytes;
    }
    public function xorByte_2(dynamic $array, int $index): dynamic {
        $mask = 0;
        if (($index == 0)) {
            $mask = 1;
        }
        if (($index == 1)) {
            $mask = 2;
        }
        if (($index == 2)) {
            $mask = 4;
        }
        if (($index == 3)) {
            $mask = 8;
        }
        if (($index == 4)) {
            $mask = 16;
        }
        if (($index == 5)) {
            $mask = 32;
        }
        if (($index == 6)) {
            $mask = 64;
        }
        if (($index == 7)) {
            $mask = \JR::i8(-127);
        }
        return $this->xor_2($array, $mask);
    }
    public function compare_2(dynamic $newByteArray, dynamic $oldByteArray): bool {
        if ((\JR::alen($newByteArray) != \JR::alen($oldByteArray))) {
            return false;
        } else {
        }
        $size = \JR::alen($newByteArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            if (($newByteArray->a[$index] != $oldByteArray->a[$index])) {
                return false;
            }
        }
        return true;
    }
    public function compareWithStats_4(dynamic $newByteArray, int $newSize, dynamic $oldByteArray, dynamic $stats): bool {
        if (($newSize != \JR::alen($oldByteArray))) {
            $stats->a[0] = -1;
            $stats->a[2] = $newSize;
            $stats->a[3] = \JR::alen($oldByteArray);
            return false;
        } else {
            $stats->a[0] = $newSize;
        }
        $stats->a[1] = 0;
        $size = $newSize;
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            if (($newByteArray->a[$index] != $oldByteArray->a[$index])) {
                return false;
            }
            $stats->a[1] = \JR::i32($stats->a[1] + 1);
        }
        return true;
    }
}

<<__DynamicallyCallable>>
function jclinit_ByteUtil(): void {
    \org\allbinary\logic\java\byteutil\ByteUtil::jclinit();
}

