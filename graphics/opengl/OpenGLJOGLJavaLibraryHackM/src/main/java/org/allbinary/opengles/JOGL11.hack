// Generated Code Do Not Modify
namespace org\allbinary\opengles;

class JOGL11 extends \org\allbinary\opengles\JOGL10 implements \javax\microedition\khronos\opengles\GL11 {
    public dynamic $gl11 = null;
    public static bool $jci_JOGL11 = false;

    public static function jclinit(): void {
        if (self::$jci_JOGL11) {
            return;
        }
        self::$jci_JOGL11 = true;
    }

    public function initFields_JOGL11(): this {
        return $this;
    }
    public function jinit_JOGL11_1(dynamic $gl): this {
        $this->jinit_JOGL11_2($gl, $gl);
        return $this;
    }
    public function jinit_JOGL11_2(dynamic $gl, dynamic $gl2): this {
        $this->jinit_JOGL10_2($gl, $gl2);
        $this->initFields_JOGL11();
        $this->gl11 = $this->getJOGLGL_0();
        return $this;
    }
    public function glBindBuffer_2(int $target, int $buffer): void {
        $this->gl11->glBindBuffer_2($target, $buffer);
    }
    public function glBufferData_4(int $target, int $size, dynamic $data, int $usage): void {
        $this->gl11->glBufferData_4($target, $size, $data, $usage);
    }
    public function glBufferSubData_4(int $target, int $offset, int $size, dynamic $data): void {
        $this->gl11->glBufferSubData_4($target, $offset, $size, $data);
    }
    public function glClipPlanef_3(int $plane, dynamic $equation, int $offset): void {
        $this->gl11->glClipPlanef_3($plane, $equation, $offset);
    }
    public function glClipPlanef_2(int $plane, dynamic $equation): void {
        $this->gl11->glClipPlanef_2($plane, $equation);
    }
    public function glColor4ub_4(int $red, int $green, int $blue, int $alpha): void {
        $this->gl11->glColor4ub_4($red, $green, $blue, $alpha);
    }
    public function glColorPointer_4_int_int_int_int(int $size, int $type, int $stride, int $offset): void {
        $this->gl11->glColorPointer_4($size, $type, $stride, $offset);
    }
    public function glDeleteBuffers_3(int $n, dynamic $buffers, int $offset): void {
        $this->gl11->glDeleteBuffers_3($n, $buffers, $offset);
    }
    public function glDeleteBuffers_2(int $n, dynamic $buffers): void {
        $this->gl11->glDeleteBuffers_2($n, $buffers);
    }
    public function glDrawElements_4_int_int_int_int(int $mode, int $count, int $type, int $offset): void {
        $this->gl11->glDrawElements_4($mode, $count, $type, $offset);
    }
    public function glGenBuffers_3(int $n, dynamic $buffers, int $offset): void {
        $this->gl11->glGenBuffers_3($n, $buffers, $offset);
    }
    public function glGenBuffers_2(int $n, dynamic $buffers): void {
        $this->gl11->glGenBuffers_2($n, $buffers);
    }
    public function glGetBufferParameteriv_4(int $target, int $pname, dynamic $params, int $offset): void {
        $this->gl11->glGetBufferParameteriv_4($target, $pname, $params, $offset);
    }
    public function glGetBufferParameteriv_3(int $target, int $pname, dynamic $params): void {
        $this->gl11->glGetBufferParameteriv_3($target, $pname, $params);
    }
    public function glGetClipPlanef_3(int $pname, dynamic $eqn, int $offset): void {
        $this->gl11->glGetClipPlanef_3($pname, $eqn, $offset);
    }
    public function glGetClipPlanef_2(int $pname, dynamic $eqn): void {
        $this->gl11->glGetClipPlanef_2($pname, $eqn);
    }
    public function glGetFloatv_3(int $pname, dynamic $params, int $offset): void {
        $this->gl11->glGetFloatv_3($pname, $params, $offset);
    }
    public function glGetFloatv_2(int $pname, dynamic $params): void {
        $this->gl11->glGetFloatv_2($pname, $params);
    }
    public function glGetLightfv_4(int $light, int $pname, dynamic $params, int $offset): void {
        $this->gl11->glGetLightfv_4($light, $pname, $params, $offset);
    }
    public function glGetLightfv_3(int $light, int $pname, dynamic $params): void {
        $this->gl11->glGetLightfv_3($light, $pname, $params);
    }
    public function glGetMaterialfv_4(int $face, int $pname, dynamic $params, int $offset): void {
        $this->gl11->glGetMaterialfv_4($face, $pname, $params, $offset);
    }
    public function glGetMaterialfv_3(int $face, int $pname, dynamic $params): void {
        $this->gl11->glGetMaterialfv_3($face, $pname, $params);
    }
    public function glGetTexEnviv_4(int $env, int $pname, dynamic $params, int $offset): void {
        $this->gl11->glGetTexEnviv_4($env, $pname, $params, $offset);
    }
    public function glGetTexEnviv_3(int $env, int $pname, dynamic $params): void {
        $this->gl11->glGetTexEnviv_3($env, $pname, $params);
    }
    public function glGetTexParameterfv_4(int $target, int $pname, dynamic $params, int $offset): void {
        $this->gl11->glGetTexParameterfv_4($target, $pname, $params, $offset);
    }
    public function glGetTexParameterfv_3(int $target, int $pname, dynamic $params): void {
        $this->gl11->glGetTexParameterfv_3($target, $pname, $params);
    }
    public function glGetTexParameteriv_4(int $target, int $pname, dynamic $params, int $offset): void {
        $this->gl11->glGetTexParameteriv_4($target, $pname, $params, $offset);
    }
    public function glGetTexParameteriv_3(int $target, int $pname, dynamic $params): void {
        $this->gl11->glGetTexParameteriv_3($target, $pname, $params);
    }
    public function glIsBuffer_1(int $buffer): bool {
        return $this->gl11->glIsBuffer_1($buffer);
    }
    public function glIsEnabled_1(int $cap): bool {
        return $this->gl11->glIsEnabled_1($cap);
    }
    public function glIsTexture_1(int $texture): bool {
        return $this->gl11->glIsTexture_1($texture);
    }
    public function glNormalPointer_3_int_int_int(int $type, int $stride, int $offset): void {
        $this->gl11->glNormalPointer_3($type, $stride, $offset);
    }
    public function glPointParameterf_2(int $pname, num $param): void {
        $this->gl11->glPointParameterf_2($pname, $param);
    }
    public function glPointParameterfv_3(int $pname, dynamic $params, int $offset): void {
        $this->gl11->glPointParameterfv_3($pname, $params, $offset);
    }
    public function glPointParameterfv_2(int $pname, dynamic $params): void {
        $this->gl11->glPointParameterfv_2($pname, $params);
    }
    public function glTexCoordPointer_4_int_int_int_int(int $size, int $type, int $stride, int $offset): void {
        $this->gl11->glTexCoordPointer_4($size, $type, $stride, $offset);
    }
    public function glTexEnvi_3(int $target, int $pname, int $param): void {
        $this->gl11->glTexEnvi_3($target, $pname, $param);
    }
    public function glTexEnviv_4(int $target, int $pname, dynamic $params, int $offset): void {
        $this->gl11->glTexEnviv_4($target, $pname, $params, $offset);
    }
    public function glTexEnviv_3(int $target, int $pname, dynamic $params): void {
        $this->gl11->glTexEnviv_3($target, $pname, $params);
    }
    public function glTexParameterfv_4(int $target, int $pname, dynamic $params, int $offset): void {
        $this->gl11->glTexParameterfv_4($target, $pname, $params, $offset);
    }
    public function glTexParameterfv_3(int $target, int $pname, dynamic $params): void {
        $this->gl11->glTexParameterfv_3($target, $pname, $params);
    }
    public function glTexParameteri_3(int $target, int $pname, int $param): void {
        $this->gl11->glTexParameteri_3($target, $pname, $param);
    }
    public function glTexParameteriv_4(int $target, int $pname, dynamic $params, int $offset): void {
        $this->gl11->glTexParameteriv_4($target, $pname, $params, $offset);
    }
    public function glTexParameteriv_3(int $target, int $pname, dynamic $params): void {
        $this->gl11->glTexParameteriv_3($target, $pname, $params);
    }
    public function glTexParameterxv_4(int $target, int $pname, dynamic $params, int $offset): void {
        $this->gl11->glTexParameteriv_4($target, $pname, $params, $offset);
    }
    public function glVertexPointer_4_int_int_int_int(int $size, int $type, int $stride, int $offset): void {
        $this->gl11->glVertexPointer_4($size, $type, $stride, $offset);
    }
    public function glColorPointer_4_int_int_int_Buffer(int $a1, int $a2, int $a3, dynamic $a4): void {
        (new \ReflectionMethod(parent::class, 'glColorPointer_4'))->invoke($this, $a1, $a2, $a3, $a4);
    }
    public function glColorPointer_4(int $a1, int $a2, int $a3, mixed $a4): void {
        if (\JR::isInt($a1) && \JR::isInt($a2) && \JR::isInt($a3) && \JR::isInt($a4)) {
            $this->glColorPointer_4_int_int_int_int($a1, $a2, $a3, \JR::asInt($a4)); return;
        }
        if (\JR::isInt($a1) && \JR::isInt($a2) && \JR::isInt($a3) && (\JR::isA($a4, 'Buffer') || $a4 === null)) {
            $this->glColorPointer_4_int_int_int_Buffer($a1, $a2, $a3, \JR::dyn($a4)); return;
        }
        $this->glColorPointer_4_int_int_int_int($a1, $a2, $a3, \JR::asInt($a4)); return;
    }
    public function glDrawElements_4_int_int_int_Buffer(int $a1, int $a2, int $a3, dynamic $a4): void {
        (new \ReflectionMethod(parent::class, 'glDrawElements_4'))->invoke($this, $a1, $a2, $a3, $a4);
    }
    public function glDrawElements_4(int $a1, int $a2, int $a3, mixed $a4): void {
        if (\JR::isInt($a1) && \JR::isInt($a2) && \JR::isInt($a3) && \JR::isInt($a4)) {
            $this->glDrawElements_4_int_int_int_int($a1, $a2, $a3, \JR::asInt($a4)); return;
        }
        if (\JR::isInt($a1) && \JR::isInt($a2) && \JR::isInt($a3) && (\JR::isA($a4, 'Buffer') || $a4 === null)) {
            $this->glDrawElements_4_int_int_int_Buffer($a1, $a2, $a3, \JR::dyn($a4)); return;
        }
        $this->glDrawElements_4_int_int_int_int($a1, $a2, $a3, \JR::asInt($a4)); return;
    }
    public function glNormalPointer_3_int_int_Buffer(int $a1, int $a2, dynamic $a3): void {
        (new \ReflectionMethod(parent::class, 'glNormalPointer_3'))->invoke($this, $a1, $a2, $a3);
    }
    public function glNormalPointer_3(int $a1, int $a2, mixed $a3): void {
        if (\JR::isInt($a1) && \JR::isInt($a2) && \JR::isInt($a3)) {
            $this->glNormalPointer_3_int_int_int($a1, $a2, \JR::asInt($a3)); return;
        }
        if (\JR::isInt($a1) && \JR::isInt($a2) && (\JR::isA($a3, 'Buffer') || $a3 === null)) {
            $this->glNormalPointer_3_int_int_Buffer($a1, $a2, \JR::dyn($a3)); return;
        }
        $this->glNormalPointer_3_int_int_int($a1, $a2, \JR::asInt($a3)); return;
    }
    public function glTexCoordPointer_4_int_int_int_Buffer(int $a1, int $a2, int $a3, dynamic $a4): void {
        (new \ReflectionMethod(parent::class, 'glTexCoordPointer_4'))->invoke($this, $a1, $a2, $a3, $a4);
    }
    public function glTexCoordPointer_4(int $a1, int $a2, int $a3, mixed $a4): void {
        if (\JR::isInt($a1) && \JR::isInt($a2) && \JR::isInt($a3) && \JR::isInt($a4)) {
            $this->glTexCoordPointer_4_int_int_int_int($a1, $a2, $a3, \JR::asInt($a4)); return;
        }
        if (\JR::isInt($a1) && \JR::isInt($a2) && \JR::isInt($a3) && (\JR::isA($a4, 'Buffer') || $a4 === null)) {
            $this->glTexCoordPointer_4_int_int_int_Buffer($a1, $a2, $a3, \JR::dyn($a4)); return;
        }
        $this->glTexCoordPointer_4_int_int_int_int($a1, $a2, $a3, \JR::asInt($a4)); return;
    }
    public function glVertexPointer_4_int_int_int_Buffer(int $a1, int $a2, int $a3, dynamic $a4): void {
        (new \ReflectionMethod(parent::class, 'glVertexPointer_4'))->invoke($this, $a1, $a2, $a3, $a4);
    }
    public function glVertexPointer_4(int $a1, int $a2, int $a3, mixed $a4): void {
        if (\JR::isInt($a1) && \JR::isInt($a2) && \JR::isInt($a3) && \JR::isInt($a4)) {
            $this->glVertexPointer_4_int_int_int_int($a1, $a2, $a3, \JR::asInt($a4)); return;
        }
        if (\JR::isInt($a1) && \JR::isInt($a2) && \JR::isInt($a3) && (\JR::isA($a4, 'Buffer') || $a4 === null)) {
            $this->glVertexPointer_4_int_int_int_Buffer($a1, $a2, $a3, \JR::dyn($a4)); return;
        }
        $this->glVertexPointer_4_int_int_int_int($a1, $a2, $a3, \JR::asInt($a4)); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_JOGL11(): void {
    \org\allbinary\opengles\JOGL11::jclinit();
}

