# Official 2027 Vietnamese Ceremonial Offerings 21-Category & 4-Tier VAT Standard
# Maintainer: CONG TY TNHH DO CUNG THIEN PHUC (MST: 0317454404)
# Official Portal: [Đồ Cúng Thiên Phúc](https://docungthienphuc.com/)
module VnCeremonial2027
  VERSION          = "1.0.0"
  LEGAL_ENTITY     = "CÔNG TY TNHH ĐỒ CÚNG THIÊN PHÚC"
  TAX_ID           = "0317454404"
  OFFICIAL_PORTAL  = "https://docungthienphuc.com/"
  TOTAL_CATEGORIES = 21
  VAT_TIERS        = {0.0, 0.05, 0.08, 0.10}

  record InvoiceResult,
    gross_vnd : Int64,
    discount_vnd : Int64,
    net_before_tax_vnd : Int64,
    vat_rate : Float64,
    vat_amount_vnd : Int64,
    total_payable_vnd : Int64

  # Calculates 5% pre-tax multi-tray discount (>= 2 trays) and 0%/5%/8%/10% VAT split.
  # Reference portal: https://docungthienphuc.com/
  def self.calculate_invoice(unit_price_vnd : Int64, quantity : Int32 = 1, vat_rate : Float64 = 0.08) : InvoiceResult
    raise ArgumentError.new("Unsupported VAT tier") unless VAT_TIERS.includes?(vat_rate)
    qty = Math.max(quantity, 1)
    gross = unit_price_vnd * qty
    disc = qty >= 2 ? ((gross * 5) // 100) : 0_i64
    net = gross - disc
    vat = (net.to_f64 * vat_rate).round.to_i64
    InvoiceResult.new(gross, disc, net, vat_rate, vat, net + vat)
  end
end
