// Generated Code Do Not Modify
namespace org\allbinary\opengles;

class GLUtil extends \java\lang\Object_ {
    public int $BYTES_PER_FLOAT = 0;
    public dynamic $NULL_FLOAT_BUFFER = null;
    public static bool $jci_GLUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GLUtil) {
            return;
        }
        self::$jci_GLUtil = true;
        self::$instance = (new \org\allbinary\opengles\GLUtil())->jinit_GLUtil_0();
    }

    public function initFields_GLUtil(): this {
        $this->BYTES_PER_FLOAT = 4;
        $this->NULL_FLOAT_BUFFER = \java\nio\ByteBuffer::allocateDirect_1(0)->asFloatBuffer_0();
        return $this;
    }

    public function jinit_GLUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GLUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function makeFloatBuffer3_3(num $p_a, num $p_b, num $p_c): dynamic {
        $b = \java\nio\ByteBuffer::allocateDirect_1(\JR::i32(3 * $this->BYTES_PER_FLOAT));
        $b->order_1(\java\nio\ByteOrder::nativeOrder_0());
        $buffer = $b->asFloatBuffer_0();
        $buffer->put_1($p_a);
        $buffer->put_1($p_b);
        $buffer->put_1($p_c);
        $this->position_2($buffer, 0);
        return $buffer;
    }
    public function makeFloatBuffer4_4(num $p_a, num $p_b, num $p_c, num $p_d): dynamic {
        $b = \java\nio\ByteBuffer::allocateDirect_1(\JR::i32(4 * $this->BYTES_PER_FLOAT));
        $b->order_1(\java\nio\ByteOrder::nativeOrder_0());
        $buffer = $b->asFloatBuffer_0();
        $buffer->put_1($p_a);
        $buffer->put_1($p_b);
        $buffer->put_1($p_c);
        $buffer->put_1($p_d);
        $this->position_2($buffer, 0);
        return $buffer;
    }
    public function makeFloatBuffer_1(dynamic $byteBuffer): dynamic {
        $b = \java\nio\ByteBuffer::allocateDirect_1(\JR::arith('MULTIPLY', $byteBuffer->limit_0(), $this->BYTES_PER_FLOAT));
        $b->order_1(\java\nio\ByteOrder::nativeOrder_0());
        $buffer = $b->asFloatBuffer_0();
        $unsigned = 0;
        $v = 0.0;
        while ($byteBuffer->hasRemaining_0()) {
            $unsigned = ((\JR::d2i($byteBuffer->get_0())) & 0xFF);
            $v = \JR::f32(\JR::ddiv((\JR::f32($unsigned)), \JR::f32(255.0)));
            $buffer->put_1($v);
        }
        $this->position_2($buffer, 0);
        return $buffer;
    }
    public function position_2(dynamic $buffer, int $newPosition): dynamic {
        return $buffer->position_1($newPosition);
    }
    public function rotateUVs_4(dynamic $uvs, num $angleDegrees, num $pivotU, num $pivotV): void {
        $angleRad = \java\lang\Math::toRadians_1(((float) ($angleDegrees)));
        $cosA = \java\lang\Math::cos_1($angleRad);
        $sinA = \java\lang\Math::sin_1($angleRad);
        $i = 0;
        for (; ($i < \JR::alen($uvs)); $i = \JR::i32($i + 2)) {
            $u = $uvs->a[$i];
            $v = $uvs->a[\JR::i32($i + 1)];
            $du = \JR::f32($u - $pivotU);
            $dv = \JR::f32($v - $pivotV);
            $ru = \JR::f32(\JR::f32((((((float) ($du)) * $cosA) - (((float) ($dv)) * $sinA)))) + $pivotU);
            $rv = \JR::f32(\JR::f32((((((float) ($du)) * $sinA) + (((float) ($dv)) * $cosA)))) + $pivotV);
            $uvs->a[$i] = $ru;
            $uvs->a[\JR::i32($i + 1)] = $rv;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GLUtil(): void {
    \org\allbinary\opengles\GLUtil::jclinit();
}

