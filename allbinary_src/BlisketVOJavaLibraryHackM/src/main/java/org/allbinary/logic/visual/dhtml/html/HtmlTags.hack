// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html;

class HtmlTags extends \java\lang\Object_ {
    public dynamic $htmlTagVector = null;
    public static bool $jci_HtmlTags = false;

    public static function jclinit(): void {
        if (self::$jci_HtmlTags) {
            return;
        }
        self::$jci_HtmlTags = true;
    }

    public function initFields_HtmlTags(): this {
        return $this;
    }
    public function jinit_HtmlTags_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HtmlTags();
        $this->htmlTagVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function get_1(int $index): dynamic {
        return $this->htmlTagVector->get_1($index);
    }
    public function add_1(dynamic $htmlTag): void {
        $this->htmlTagVector->add_1($htmlTag);
    }
    public function size_0(): int {
        return $this->htmlTagVector->size_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlTags(): void {
    \org\allbinary\logic\visual\dhtml\html\HtmlTags::jclinit();
}

