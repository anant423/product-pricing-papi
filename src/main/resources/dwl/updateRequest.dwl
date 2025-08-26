%dw 2.0
output application/json skipNullOn="everywhere"
---
payload map {
  "Id": $.id,
  "ExternalId": $.externalId,
  "Name": $.name,
  "Description": $.description,
  "Currency_Code__c": $.currencyCode,
  "Product_Price__c": $.productPrice
}