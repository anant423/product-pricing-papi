%dw 2.0
output application/java
---
payload map {
  "ExternalId": $.externalId,
  "Name": $.name,
  "ProductCode": $.productCode,
  "Description": $.description,
  "Currency_Code__c": $.currencyCode,
  "Product_Price__c": $.productPrice
}