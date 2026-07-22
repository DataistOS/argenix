def calculate_final_price(
    p_base: float,
    usd_buy: float,
    usd_today: float,
    t: float,
    m: float,
    profit: float,
    fee: float
) -> dict:
    """
    محاسبه قیمت فروش نهایی و بهای تمام‌شده بر اساس موتور Argenix
    """
    # گام اول: به‌روزرسانی قیمت بر اساس رشد نرخ دلار
    price_usd_adjusted = p_base * (usd_today / usd_buy)

    # گام دوم: اعمال هزینه خواب سرمایه و انبارداری (t ماه)
    price_with_holding_cost = price_usd_adjusted * ((1 + m) ** t)

    # گام سوم: اضافه کردن حاشیه سود تجاری
    price_with_profit = price_with_holding_cost * (1 + profit)

    # گام چهارم: اعمال هزینه‌های جانبی فروش (کمیسیون، مالیات و...) روی قیمت نهایی
    final_selling_price = price_with_profit / (1 - fee)

    # محاسبه سود خالص ریالی
    profit_amount = price_with_profit - price_with_holding_cost

    return {
        "price_usd_adjusted": round(price_usd_adjusted, 2),
        "price_with_holding_cost": round(price_with_holding_cost, 2),
        "final_selling_price": round(final_selling_price, 2),
        "profit_amount": round(profit_amount, 2)
    }


if __name__ == "__main__":
    # ۱. نمایش خروجی مثال پیش‌فرض (موبایل)
    P_BASE = 15_000_000
    USD_BUY = 50_000
    USD_TODAY = 70_000
    T = 6
    M = 0.015
    PROFIT = 0.10
    FEE = 0.05

    default_result = calculate_final_price(
        p_base=P_BASE,
        usd_buy=USD_BUY,
        usd_today=USD_TODAY,
        t=T,
        m=M,
        profit=PROFIT,
        fee=FEE
    )

    print("==========================================")
    print("      Argenix - Pricing Engine Output     ")
    print("==========================================")
    print(f"مثال پیش‌فرض (موبایل):")
    print(f"به‌روزرسانی دلاری: {default_result['price_usd_adjusted']:,} تومان")
    print(f"بهای تمام‌شده با احتساب خواب سرمایه: {default_result['price_with_holding_cost']:,} تومان")
    print(f"قیمت فروش نهایی (پیشنهادی): {default_result['final_selling_price']:,} تومان")
    print(f"مبلغ سود خالص: {default_result['profit_amount']:,} تومان")
    print("==========================================\n")

    # ۲. بخش تعاملی برای دریافت ورودی از کاربر
    print("--- محاسبه‌گر سفارشی کالا ---")
    print("لطفاً مقادیر مورد نظر خود را وارد کنید (یا برای استفاده از مقادیر پیش‌فرضِ بالا، Enter بزنید):\n")

    try:
        user_p_base = input(f"قیمت خرید اولیه به تومان [پیش‌فرض {P_BASE}]: ").strip()
        p_base = float(user_p_base) if user_p_base else P_BASE

        user_usd_buy = input(f"قیمت دلار در روز خرید [پیش‌فرض {USD_BUY}]: ").strip()
        usd_buy = float(user_usd_buy) if user_usd_buy else USD_BUY

        user_usd_today = input(f"قیمت دلار امروز [پیش‌فرض {USD_TODAY}]: ").strip()
        usd_today = float(user_usd_today) if user_usd_today else USD_TODAY

        user_t = input(f"مدت ماندگاری به ماه (t) [پیش‌فرض {T}]: ").strip()
        t = float(user_t) if user_t else T

        user_m = input(f"هزینه خواب سرمایه ماهیانه مثل 0.015 [پیش‌فرض {M}]: ").strip()
        m = float(user_m) if user_m else M

        user_profit = input(f"حاشیه سود مثل 0.10 [پیش‌فرض {PROFIT}]: ").strip()
        profit = float(user_profit) if user_profit else PROFIT

        user_fee = input(f"هزینه‌های جانبی و کمیسیون مثل 0.05 [پیش‌فرض {FEE}]: ").strip()
        fee = float(user_fee) if user_fee else FEE

        # محاسبه با مقادیر جدید کاربر
        user_result = calculate_final_price(
            p_base=p_base,
            usd_buy=usd_buy,
            usd_today=usd_today,
            t=t,
            m=m,
            profit=profit,
            fee=fee
        )

        print("\n==========================================")
        print("     نتیجه محاسبه برای کالای شما      ")
        print("==========================================")
        print(f"به‌روزرسانی دلاری: {user_result['price_usd_adjusted']:,} تومان")
        print(f"بهای تمام‌شده با احتساب خواب سرمایه: {user_result['price_with_holding_cost']:,} تومان")
        print(f"قیمت فروش نهایی (پیشنهادی): {user_result['final_selling_price']:,} تومان")
        print(f"مبلغ سود خالص: {user_result['profit_amount']:,} تومان")
        print("==========================================")

    except ValueError:
        print("\nخطا: لطفاً فقط مقادیر عددی معتبر وارد کنید.")
