SELECT DISTINCT
   pha.segment1 PO_NUMBER,
   :xCorrelationId as X_CORRELATION_ID,
   pla.line_num PO_LINE_NUMBER,
   (
      SELECT
         Substr(msi.segment1, 1, 40) 
      FROM
         apps.mtl_system_items msi 
      WHERE
         msi.inventory_item_id = pla.item_id 
         AND organization_id = 102 
   )
   "WHO_ITEM_CODE",
   xxgla.product_code "PRODUCT_CODE",
   pla.item_description DESCRIPTION,
   xslda.description LONG_DESCRIPTION,
   haou6.name "REQUESTING_UNIT",
   (
      SELECT
         mcb.segment2 
      FROM
         apps.mtl_categories_b mcb 
      WHERE
         mcb.category_id = pla.category_id 
   )
   "CATALOGUE",
   (
      SELECT
         mcb.segment3 
      FROM
         apps.mtl_categories_b mcb 
      WHERE
         mcb.category_id = pla.category_id 
   )
   "CATEGORY",
   papf1.full_name "REQUESTOR_NAME",
   xxgra.registration_num REGISTRATION_NUM,
   xxgla.reg_line_type,
   (
      SELECT
         location_code 
      FROM
         apps.hr_locations_all_tl 
      WHERE
         location_id = pha.bill_to_location_id 
         AND LANGUAGE = 'US' 
   )
   "BILL_TO_LOCATION",
   Nvl( ( 
   SELECT DISTINCT
      flv1.meaning 
   FROM
      apps.fnd_lookup_values flv1 
   WHERE
      flv1.lookup_code = pha.fob_lookup_code 
      AND flv1.lookup_type = 'FOB' 
      AND flv1.LANGUAGE = 'US' 
      AND enabled_flag = 'Y' 
      AND Trunc(SYSDATE) BETWEEN start_date_active AND Nvl( end_date_active, Trunc(SYSDATE) ) 
      AND view_application_id = 201 ), pha.fob_lookup_code ) INCO_TERMS,
      xsod.green_light GREENLIGHT,
      xsod.payable_from,
      xsod.payable_upto,
      xxgla.mode_of_shipment MODE_OF_SHIPMENT,
      xsla.shipping_weight SHIPPING_WT,
      xsla.shipping_volume SHIPPING_VOL,
      xsla.dgr_un HAZARDOUS,
      xsla.keep_cool KEEP_COOL,
      aps.segment1 SUPPLIER_NUMBER,
      vendor_name SUPPLIER_NAME,
      vendor_site_code VENDOR_SITE_ID,
      apsa.country "SUPPLIER_COUNTRY_ISO",
      (
         SELECT
            territory_short_name 
         FROM
            apps.fnd_territories_vl c 
         WHERE
            c.iso_territory_code = apsa.country 
      )
      "SUPPLIER_COUNTRY",
      (
         SELECT
            full_name 
         FROM
            apps.per_all_people_f a,
            apps.po_agents pa 
         WHERE
            pa.agent_id = a.person_id 
            AND Trunc(SYSDATE) BETWEEN a.effective_start_date AND a.effective_end_date 
            AND pa.agent_id = pha.agent_id 
      )
      "BUYER_NAME",
      pha.authorization_status "Current_Status",
      pha.closed_code "Closure_Status",
      pha.creation_date "PO_Creation_Date",
      (
         SELECT
            Min(action_date) 
         FROM
            apps.po_action_history pah 
         WHERE
            object_type_code = 'PO' 
            AND action_code = 'APPROVE' 
            AND pah.object_id = pha.po_header_id 
      )
      "First Approved Date",
      (
         SELECT
            Max(action_date) 
         FROM
            apps.po_action_history pah 
         WHERE
            object_type_code = 'PO' 
            AND action_code = 'APPROVE' 
            AND pah.object_id = pha.po_header_id 
      )
      "LAST_APPROVED_DATE",
      expected_delivery_date "Expected_Delivery_Date",
      (
         SELECT
            territory_short_name 
         FROM
            apps.fnd_territories_vl c 
         WHERE
            c.iso_territory_code = xsla.country_of_origin 
      )
      "COUNTRY_OF_ORIGIN",
      (
         SELECT
            territory_short_name 
         FROM
            apps.xxprt_shipping_address_all xxsaa,
            apps.fnd_territories_vl fv 
         WHERE
            xxsha1.shipping_header_id = xxsaa.shipping_header_id 
            AND fv.territory_code = country 
            AND address_type = 'C' 
      )
      "CONSIGNEE_COUNTRY",
      xsla.commodity_code COMMODITY_CODE,
      (
         SELECT
            description 
         FROM
            apps.fnd_lookup_values 
         WHERE
            lookup_code = xsla.commodity_code 
            AND lookup_type = 'XXWHO_PRT_COMMODITY_CODES' 
            AND LANGUAGE = 'US' 
            AND enabled_flag = 'Y' 
            AND Trunc(SYSDATE) BETWEEN start_date_active AND Nvl( end_date_active, Trunc( SYSDATE ) ) 
      )
      "COMMODITY_CODE_DESCRIPTION",
      (
         SELECT
            full_name 
         FROM
            apps.per_all_people_f 
         WHERE
            person_id = pha.attribute1 
            AND Trunc(SYSDATE) BETWEEN Trunc(Nvl(effective_start_date, SYSDATE)) AND Trunc( Nvl(effective_end_date, SYSDATE) ) 
      )
      PO_ENQUIRY_CONTACT,
      flv2.meaning "PROCUREMENT_TYPE",
      xsla.uom UOM,
      pha.currency_code CURRENCY_CODE,
      pla.unit_price UNIT_PRICE,
      pla.unit_price * plla.quantity PO_LINE_AMOUNT,
      plla.quantity QUANTITY,
      plla.quantity_received QUANTITY_RECEIVED,
      plla.quantity_billed QUANTITY_INVOICED,
      plla.quantity_cancelled QUANTITY_CANCELLED,
      pha.po_header_id PO_HEADER_ID,
      pla.po_line_id PO_LINE_ID,
      xxsha1.shipping_header_id SHIPPING_HEADER_ID,
      pha.last_update_date PO_LAST_UPDATE_DATE,
      papf.full_name PO_LAST_UPDATED_BY 
   FROM
      apps.po_headers_all pha,
      apps.xxwrp_goods_reg_all xxgra,
      apps.xxwrp_goods_lines_all xxgla,
      apps.fnd_user fu,
      apps.per_all_people_f papf1,
      apps.per_all_assignments_f paaf1,
      apps.po_lines_all pla,
      apps.po_distributions_all pda,
      apps.pa_projects_all ppa,
      apps.xxwp_projects_all wpa,
      apps.fnd_lookup_values flv2,
      apps.hr_all_organization_units haou6,
      apps.xxprt_shipping_headers_all xxsha1,
      apps.xxprt_shipping_lines_all xsla,
      apps.po_line_locations_all plla,
      apps.ap_suppliers aps,
      apps.ap_supplier_sites_all apsa,
      apps.xxprt_shipping_other_det_all xsod,
      apps.xxprt_shipping_line_desc_all xslda,
      apps.fnd_user fu1,
      apps.per_all_people_f papf 
   WHERE
      pha.segment1 = xxgla.po_number 
      AND pha.po_header_id = xxgla.po_header_id 
      and xxgla.po_line_id = pla.po_line_id
      AND xxgla.registration_id = xxgra.registration_id 
      AND xxgra.created_by = fu.user_id 
      AND fu.employee_id = papf1.person_id 
      AND papf1.person_id = paaf1.person_id 
      AND paaf1.primary_flag = 'Y' 
      AND Trunc(SYSDATE) BETWEEN papf1.effective_start_date AND papf1.effective_end_date 
      AND Trunc(SYSDATE) BETWEEN paaf1.effective_start_date AND paaf1.effective_end_date 
      AND pha.vendor_id = aps.vendor_id 
      AND pha.vendor_site_id = apsa.vendor_site_id 
      AND pha.po_header_id = pla.po_header_id 
      AND pla.po_line_id = pda.po_line_id 
      AND pha.po_header_id = pda.po_header_id 
      AND pda.project_id = ppa.project_id 
      AND ppa.project_id = wpa.pjm_project_id 
      AND xxgra.procurement_type = flv2.lookup_code 
      AND flv2.lookup_type = 'XXWHO_PRT_GOODS_PROC_TYPE' 
      AND flv2.LANGUAGE = 'US' 
      AND xxgra.department_id = haou6.organization_id 
      AND xxsha1.po_header_id = pha.po_header_id 
      AND xxsha1.shipping_header_id = xsla.shipping_header_id 
      AND xsla.po_line_id = pla.po_line_id 
      AND pha.po_header_id = plla.po_header_id 
      AND pla.po_line_id = plla.po_line_id 
      AND xsod.shipping_header_id = xxsha1.shipping_header_id 
      AND xsla.shipping_line_id = xslda.shipping_line_id 
      AND xxsha1.shipping_header_id = xslda.shipping_header_id 
      AND xsla.shipping_header_id = xslda.shipping_header_id 
      AND pha.last_updated_by = fu1.user_id 
      AND fu1.employee_id = papf.person_id 
      AND Trunc(SYSDATE) BETWEEN papf.effective_start_date AND papf.effective_end_date 
      AND wpa.biennium IN 
      (
         '2020-21'
      )
      AND pha.creation_date >= SYSDATE - 100 
--      AND rownum <= 1 -- TBD
   ORDER BY
      pha.segment1 ASC