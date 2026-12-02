// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\crypt;

class WeakCrypt extends \java\lang\Object_ {
    public dynamic $tsUtil = null;
    public dynamic $abCrypt = null;
    public static bool $jci_WeakCrypt = false;
    public static dynamic $keys = null;
    public static int $KEYMAX = 0;

    public static function jclinit(): void {
        if (self::$jci_WeakCrypt) {
            return;
        }
        self::$jci_WeakCrypt = true;
        self::$keys = \JR::arr(vec['qwres6qewrupoi1132790jfahleavi89398', '143uk32lngf8675gt1tv9214uvt924ut9u9', '12kvjlvlkv11445v12951v512v9m51295v1', 'gampipoiupg4g43y5u238tu2485u20u0932', 'a93u5uu02s2d2g3259u4395u409u093u9vu', 'nlkxzj90je3mln9l8l89qjf0j3v50j23r9j', '2lk5fn5j23nr8f0233vq35n23jn58vhy843', '9q24334m598t092tkn2iv0982456n425j9g', '5m9uvmt9436243m5v34g09d43i52ki35g99', 'n123lr1iubiu2br32lv32rbu23b32ub2rlb', 'va0u0iovji2ojpvj2oij22poiu4ov2uv28v', 'bkk80gn2v9uc902340ut209pcup0u09utc9', 'mn32m32neee23c42fn32nf3mf2n3fn2m3fm', 'zcxpozo3423voizupovsijevnv3n33o33n3', 'v0345324thv93h03893893vh893v8h3vhzz', 'v8na898v8wyef9ty39yv98yaw39yeeyf8ye', '45zd36d34jg09434hfshp8uj9sy8s7cyr78', 'b098yy0908vdvh983b2lb327980a76s5e5e', 'v90y9v9p8y3r98pagsdgsagyr6y3985yhfh', 'vblkzhhzp8yvzi8u4t9856456zy3rv8a388', 'da7696023rgf28dssfa98asd879hg32hewe', 'afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf', '4gijvqo8vq984hv984hj5j3511h832hf833']);
        self::$KEYMAX = \JR::alen(self::$keys);
    }

    public function initFields_WeakCrypt(): this {
        $this->tsUtil = \org\allbinary\TsUtil::getInstance_0();
        $this->abCrypt = (new \org\allbinary\logic\system\security\crypt\jcehelper\AbCrypt())->jinit_AbCrypt_1(\org\allbinary\logic\system\security\crypt\jcehelper\KeySpecFactory::getInstance_0()->DES);
        return $this;
    }
    public function jinit_WeakCrypt_1(int $key): this {
        $this->jinit_Object_0();
        $this->initFields_WeakCrypt();
        try {
            $this->abCrypt->init_1(self::$keys->a[$key]);
        } catch (\Throwable $jxN67346) {
            $jcN67346 = \JR::caught($jxN67346);
            if (($jcN67346 is \java\lang\Exception)) {
                $e = $jcN67346;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($commonStrings->EXCEPTION, $this, 'SuperCrypt(key)', $e);
            } else {
                throw $jxN67346;
            }
        }
        return $this;
    }
    public function encrypt_1(dynamic $value): dynamic {
        try {
            $crypted = $this->abCrypt->encrypt_1($this->tsUtil->getByteArray_1($value));
            return \org\allbinary\logic\system\security\crypt\DatabaseEncoder::encode_1($crypted);
        } catch (\Throwable $jxN67593) {
            $jcN67593 = \JR::caught($jxN67593);
            if (($jcN67593 is \java\lang\Exception)) {
                $e = $jcN67593;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('Encrypt Failed', $this, 'encrypt', $e);
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
            } else {
                throw $jxN67593;
            }
        }
    }
    public function decrypt_1(dynamic $value): dynamic {
        try {
            $decrypted = $this->abCrypt->decrypt_1(\org\allbinary\logic\system\security\crypt\DatabaseEncoder::decode_1($value));
            return \JR::newString($decrypted);
        } catch (\Throwable $jxN67886) {
            $jcN67886 = \JR::caught($jxN67886);
            if (($jcN67886 is \java\lang\Exception)) {
                $e = $jcN67886;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('decrypt Failed', $this, 'decrypt', $e);
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
            } else {
                throw $jxN67886;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_WeakCrypt(): void {
    \org\allbinary\logic\system\security\crypt\WeakCrypt::jclinit();
}

