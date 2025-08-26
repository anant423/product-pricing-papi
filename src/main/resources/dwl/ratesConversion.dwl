%dw 2.0
output application/json
var targetCurrency = vars.currencyCode
var conversionRates = vars.currencyRates
---
payload map (item) -> 
        item ++ {
            Converted_Price__c: (
                (
                    (item.Product_Price__c as Number) / 
                    (
                        if (item.Currency_Code__c == "USD") 1 
                        else conversionRates[item.Currency_Code__c]
                    )
                ) * 
                (
                    if (targetCurrency == "USD") 1 
                    else conversionRates[targetCurrency]
                )
            ) as String {format: "#.##"},
            Converted_Currency__c: targetCurrency
        }