%dw 2.0
output application/json skipNullOn="everywhere"

---
payload map {
    "description": $.Description,
    "productCode": $.ProductCode ,
    "externalId": $.ExternalId,
    "id": $.Id,
    "type": $.'type',
    "name": $.Name,
    "currencyCode": $.Currency_Code__c,
    "productPrice": $.Product_Price__c,
    "convertedPrice": $.Converted_Price__c,
    "convertedCurrency": $.Converted_Currency__c
}