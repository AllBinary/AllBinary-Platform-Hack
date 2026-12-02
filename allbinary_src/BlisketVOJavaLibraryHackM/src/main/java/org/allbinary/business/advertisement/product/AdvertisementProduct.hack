// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement\product;

class AdvertisementProduct extends \java\lang\Object_ implements \org\allbinary\business\advertisement\product\AdvertisementProductInterface {
    public dynamic $type = null;
    public dynamic $link = null;
    public int $number = 0;
    public dynamic $constraint = null;
    public static bool $jci_AdvertisementProduct = false;

    public static function jclinit(): void {
        if (self::$jci_AdvertisementProduct) {
            return;
        }
        self::$jci_AdvertisementProduct = true;
    }

    public function initFields_AdvertisementProduct(): this {
        return $this;
    }
    public function jinit_AdvertisementProduct_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AdvertisementProduct();
        return $this;
    }
    public function getType_0(): dynamic {
        return $this->type;
    }
    public function getLink_0(): dynamic {
        return $this->link;
    }
    public function getNumber_0(): int {
        return $this->number;
    }
    public function getTwoDimensionalConstraint_0(): dynamic {
        return $this->constraint;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvertisementProduct(): void {
    \org\allbinary\business\advertisement\product\AdvertisementProduct::jclinit();
}

