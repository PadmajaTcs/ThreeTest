SELECT
   * 
FROM
   (
      SELECT DISTINCT
         LOCAL_GLOBAL,
         MAJOR_OFFICE,
         XXIV.TYPE,
         XXIV.CATALOGUE,
         (
            SELECT DISTINCT
               FFVV.DESCRIPTION AS CATALOGUE_DESCRIPTION 
            FROM
               APPS.MTL_CATEGORIES_V MCV,
               APPS.MTL_CATEGORY_SET_VALID_CATS_V MCSVCV,
               APPS.MTL_CATEGORY_SETS_V MCSV,
               APPS.FND_FLEX_VALUES_VL FFVV,
               APPS.FND_FLEX_VALUE_SETS FFVS 
            WHERE
               MCV.CATEGORY_ID = MCSVCV.CATEGORY_ID 
               AND MCSVCV.CATEGORY_SET_ID = MCSV.CATEGORY_SET_ID 
               AND UPPER (MCSV.CATEGORY_SET_NAME) IN 
               (
                  UPPER ('Purchasing Category Set'),
                  UPPER ('WHO Regn Category Set')
               )
               AND ffvs.FLEX_VALUE_SET_NAME = 'XXWHO_PRT_INV_CATALOGUE' 
               AND ffvv.FLEX_VALUE_SET_ID = ffvs.FLEX_VALUE_SET_ID 
               AND FFVV.FLEX_VALUE = MCV.SEGMENT2 
               AND SEGMENT2 = XXIV.CATALOGUE
         )
         CATALOGUE_DESCRIPTION,
         XXIV.CATEGORY,
         (
            SELECT DISTINCT
               FFVV.DESCRIPTION AS CATEGORY_DESCRIPTION 
            FROM
               APPS.MTL_CATEGORIES_V MCV,
               APPS.MTL_CATEGORY_SET_VALID_CATS_V MCSVCV,
               APPS.MTL_CATEGORY_SETS_V MCSV,
               APPS.FND_FLEX_VALUES_VL FFVV,
               APPS.FND_FLEX_VALUE_SETS FFVS 
            WHERE
               MCV.CATEGORY_ID = MCSVCV.CATEGORY_ID 
               AND MCSVCV.CATEGORY_SET_ID = MCSV.CATEGORY_SET_ID 
               AND UPPER (mcsv.CATEGORY_SET_NAME) IN 
               (
                  UPPER ('Purchasing Category Set'),
                  UPPER ('WHO Regn Category Set')
               )
               AND ffvs.FLEX_VALUE_SET_NAME = 'XXWHO_PRT_INV_CATEGORY' 
               AND FFVV.FLEX_VALUE_SET_ID = FFVS.FLEX_VALUE_SET_ID 
               AND FFVV.FLEX_VALUE = MCV.SEGMENT3 
               AND SEGMENT3 = XXIV.CATEGORY
         )
         CATEGORY_DESCRIPTION,
         (
            SELECT
               MSIB1.SEGMENT1 
            FROM
               APPS.MTL_SYSTEM_ITEMS_B MSIB1 
            WHERE
               ORGANIZATION_ID = 102 
               AND XXIV.ITEM_ID = MSIB1.INVENTORY_ITEM_ID
         )
         WHO_ITEM_CODE,
         XXIV.DESCRIPTION,
         XXIV.PRODUCT_CODE,
         XXIV.SUPPLIER,
         ASSU.SEGMENT1 SUPPLIER_CODE,
         (
            SELECT
               FTTE.TERRITORY_SHORT_NAME 
            FROM
               APPS.FND_TERRITORIES_TL FTTE 
            WHERE
               FTTE.TERRITORY_CODE = ASSA.COUNTRY 
               AND FTTE.LANGUAGE = 'US'
         )
         SUPPLIER_COUNTRY,
         XXIV.MANUFACTURER,
         PHA.SEGMENT1 PO_NUMBER,
         PHA.START_DATE CATALOGUE_START_DATE,
         PHA.END_DATE CATALOGUE_END_DATE,
         PLA.ATTRIBUTE5 BPA_ITEM_TYPE,
         PLA.ATTRIBUTE7 BPA_LINE_STATUS,
         (
            SELECT
               FTTE1.TERRITORY_SHORT_NAME 
            FROM
               APPS.FND_TERRITORIES_TL FTTE1 
            WHERE
               FTTE1.TERRITORY_CODE = PLA.ATTRIBUTE1 
               AND FTTE1.LANGUAGE = 'US'
         )
         COUNTRY_OF_ORIGIN,
         PLA.ATTRIBUTE2 COMMODITY_CODE,
         (
            SELECT
               FLVA.DESCRIPTION 
            FROM
               APPS.FND_LOOKUP_VALUES FLVA 
            WHERE
               FLVA.LOOKUP_TYPE = 'XXWHO_PRT_COMMODITY_CODES' 
               AND FLVA.LOOKUP_CODE = PLA.ATTRIBUTE2 
               AND FLVA.LANGUAGE = 'US'
         )
         COMMODITY_CODE_DESCRIPTION,
         PHA.PO_HEADER_ID,
         XIDV.PO_LINE_ID,
         XXIV.ITEM_ID,
         MODE_OF_SHIPMENT,
         XIDV.ITEM_DESCRIPTION,
         XIDV.VENDOR_PRODUCT_NUM,
         XIDV.UNIT_PRICE,
         XIDV.QUANTITY,
         XIDV.UNIT_MEAS_LOOKUP_CODE,
         XIDV.CURRENCY_CODE,
         REC_SHIPPING_TYPE,
         SHIPPING_VOL,
         SHIPPING_WT,
         KEEP_COOL,
         HAZARDOUS,
         PERISHABLE,
         SPECIAL_FEATURE,
         PRODUCT_DESCRIPTION,
         INFORMATION_URL,
         UOM_CODE,
         INCO_TERMS,
         XIDV.CATEGORY_ID,
         LINE_TYPE,
         PHA.VENDOR_ID,
         PHA.VENDOR_SITE_ID,
         PHA.LAST_UPDATE_DATE PO_LAST_UPDATE_DATE,
         PAPF.FULL_NAME PO_LAST_UPDATED_BY 
      FROM
         APPS.XXWHO_ITEMLIST_V XXIV,
         APPS.PO_HEADERS_ALL PHA,
         APPS.PO_LINES_ALL PLA,
         APPS.XXWHO_ITEMDETAILS_V XIDV,
         AP.AP_SUPPLIERS ASSU,
         AP.AP_SUPPLIER_SITES_ALL ASSA,
         APPS.FND_USER FU,
         APPS.PER_ALL_PEOPLE_F PAPF 
      WHERE
         XXIV.PO_HEADER_ID = PHA.PO_HEADER_ID 
         AND XXIV.PO_LINE_ID = XIDV.PO_LINE_ID 
         AND XXIV.CATEGORY_ID = PLA.CATEGORY_ID 
         AND XXIV.CATEGORY_ID = XIDV.CATEGORY_ID 
         AND XXIV.ITEM_ID IN 
         (
            SELECT
               INVENTORY_ITEM_ID 
            FROM
               APPS.MTL_SYSTEM_ITEMS_B MSIB 
            WHERE
               MSIB.INVENTORY_ITEM_FLAG = 'Y' 
               AND MSIB.STOCK_ENABLED_FLAG = 'Y' 
               AND MSIB.MTL_TRANSACTIONS_ENABLED_FLAG = 'Y' 
               AND MSIB.INVENTORY_ITEM_STATUS_CODE = 'Active'
         )
         AND PHA.PO_HEADER_ID = PLA.PO_HEADER_ID 
         AND PLA.PO_LINE_ID = XIDV.PO_LINE_ID 
         AND PHA.VENDOR_ID = ASSU.VENDOR_ID 
         AND PHA.VENDOR_SITE_ID = ASSA.VENDOR_SITE_ID 
         AND PHA.LAST_UPDATED_BY = FU.USER_ID 
         AND FU.EMPLOYEE_ID = PAPF.PERSON_ID 
         AND TRUNC (SYSDATE) BETWEEN PAPF.EFFECTIVE_START_DATE AND PAPF.EFFECTIVE_END_DATE 
   )
ORDER BY
   1