 SELECT 
        DECODE (document_type,
                  'EXP', 'Manual Expenditure',
                  'ENC', 'Manual Encumbrance',
                  'REQ', 'Requisition',
                  'PO', 'Purchase Order',
                  'AP', 'Supplier Invoice',
                  NULL)||' '||AWARD_SET_ID NAME,
    project_id,
    :xCorrelationId as X_CORRELATION_ID,
    award_id,
    task_id,
    project_id||award_id||task_id||expenditure_type||organization_id PATEO,
        DECODE (document_type,
                  'EXP', 'Manual Expenditure',
                  'ENC', 'Manual Encumbrance',
                  'REQ', 'Requisition',
                  'PO', 'Purchase Order',
                  'AP', 'Supplier Invoice',
                  NULL) document_type,
    amount,
    expenditure_item_date,
    organization_id,
    cmt_number reference_number,
    registration_tr_number,
    description,
    expenditure_type,
    emp_suppl_id,
    status,
	AWARD_SET_ID,
	gl_date,
    gl_period
 FROM (SELECT 'EXP' line_type,
		          ppa.segment1,
                  gad.project_id,
                  gad.award_id,
                  t.task_id,
                  t.parent_task_id,
                  t.top_task_id,
                  t.task_number,
                  t.task_name,
                  DECODE (
                     geia.transaction_source,
                     'AP INVOICE', gea.vendor_id,
                     'AP VARIANCE', gea.vendor_id,
                     'AP ERV', gea.vendor_id,
                     'GMSAEEXPBATCH', CASE
                                         WHEN gea.orig_exp_txn_reference1
                                                 IS NULL
                                              AND gea.orig_user_exp_txn_reference
                                                     IS NULL
                                         THEN
                                            gea.incurred_by_person_id
                                         WHEN gea.orig_exp_txn_reference1
                                                 IS NULL
                                              AND gea.orig_user_exp_txn_reference
                                                     IS NOT NULL
                                         THEN
                                            gea.incurred_by_person_id
                                         WHEN gea.orig_exp_txn_reference1
                                                 IS NOT NULL
                                              AND gea.orig_user_exp_txn_reference
                                                     IS NOT NULL
                                         THEN
                                            gea.vendor_id
                                      END,
                     gea.incurred_by_person_id)
                     emp_suppl_id,
                  DECODE (
                     geia.transaction_source,
                     'GMSAEEXPBATCH', CASE
                                         WHEN gea.orig_exp_txn_reference1
                                                 IS NULL
                                              AND gea.orig_user_exp_txn_reference
                                                     IS NULL
                                         THEN
                                            NULL
                                         WHEN gea.orig_exp_txn_reference1
                                                 IS NOT NULL
                                              AND gea.orig_user_exp_txn_reference
                                                     IS NOT NULL
                                         THEN
                                            DECODE (
                                               (SELECT COUNT(
                                                          DISTINCT(segment1))
                                                  FROM apps.po_headers_all pha,
                                                       apps.po_distributions_all pda,
                                                       apps.ap_invoice_distributions_all aida
                                                 WHERE pha.po_header_id =
                                                          pda.po_header_id
                                                       AND pda.po_distribution_id =
                                                              aida.po_distribution_id
                                                       AND invoice_id =
                                                              gea.orig_exp_txn_reference1),
                                               '1', DECODE (
                                                       SUBSTR (
                                                          gea.orig_user_exp_txn_reference,
                                                          1,
                                                          2),
                                                       'TC', REPLACE (
                                                                gea.orig_user_exp_txn_reference,
                                                                'TC',
                                                                'TR'),
                                                       DECODE (
                                                          (SELECT DISTINCT
                                                                  plt.line_type
                                                             FROM apps.po_line_types plt,
                                                                  apps.po_lines_all pla,
                                                                  apps.po_distributions_all pda,
                                                                  apps.pa_expenditures_all pea,
                                                                  apps.pa_expenditure_items_all peia,
                                                                  apps.pa_cost_distribution_lines_all pccdl,
                                                                  apps.ap_invoice_distributions_all aida,
                                                                  apps.ap_invoices_all pi
                                                            WHERE pda.po_distribution_id =
                                                                     aida.po_distribution_id
                                                                  AND pi.invoice_id =
                                                                         pea.orig_exp_txn_reference1
                                                                  AND pea.expenditure_group NOT LIKE
                                                                         'EEXB%'
                                                                  AND pea.orig_user_exp_txn_reference =
                                                                         gea.orig_user_exp_txn_reference
                                                                  AND peia.expenditure_item_id =
                                                                         pccdl.expenditure_item_id
                                                                  AND pccdl.line_num =
                                                                         1
                                                                  AND peia.expenditure_id =
                                                                         pea.expenditure_id
                                                                  AND pea.orig_exp_txn_reference1 =
                                                                         gea.orig_exp_txn_reference1
                                                                  AND plt.line_type =
                                                                         'Travel'
                                                                  AND plt.line_type_id =
                                                                         pla.line_type_id
                                                                  AND pla.po_line_id(+) =
                                                                         pda.po_line_id
                                                                  AND aida.invoice_line_number =
                                                                         pccdl.system_reference3 
                                                                  AND aida.invoice_id =
                                                                         pi.invoice_id),
                                                          'Travel', (SELECT DISTINCT
                                                                            pda.req_header_reference_num
                                                                       FROM apps.po_line_types plt,
                                                                            apps.po_lines_all pla,
                                                                            apps.po_distributions_all pda,
                                                                            apps.ap_invoice_distributions_all aida,
                                                                            apps.ap_invoices_all pi,
                                                                            apps.pa_expenditures_all pea,
                                                                            apps.pa_expenditure_items_all peia,
                                                                            apps.pa_cost_distribution_lines_all pccdl
                                                                      WHERE pda.po_distribution_id =
                                                                               aida.po_distribution_id
                                                                            AND pi.invoice_id =
                                                                                   pea.orig_exp_txn_reference1
                                                                            AND pea.expenditure_group NOT LIKE
                                                                                   'EEXB%'
                                                                            AND pea.orig_user_exp_txn_reference =
                                                                                   gea.orig_user_exp_txn_reference
                                                                            AND aida.po_distribution_id
                                                                                   IS NOT NULL
                                                                            AND plt.line_type =
                                                                                   'Travel'
                                                                            AND plt.line_type_id =
                                                                                   pla.line_type_id
                                                                            AND pla.po_line_id(+) =
                                                                                   pda.po_line_id
                                                                            AND aida.invoice_line_number =
                                                                                   pccdl.system_reference3
                                                                            AND aida.invoice_id =
                                                                                   pi.invoice_id
                                                                            AND peia.expenditure_item_id =
                                                                                   pccdl.expenditure_item_id
                                                                            AND pccdl.line_num =
                                                                                   1
                                                                            AND peia.expenditure_id =
                                                                                   pea.expenditure_id
                                                                            AND pea.orig_exp_txn_reference1 =
                                                                                   gea.orig_exp_txn_reference1),
                                                          (SELECT DISTINCT prla.attribute1  
                                                             FROM apps.po_req_distributions_all prda,
                                                                  apps.po_requisition_lines_all prla,
                                                                  apps.po_requisition_headers_all prha,
                                                                  apps.po_distributions_all pda,
                                                                  apps.po_lines_all pla,
                                                                  apps.po_headers_all pha,
                                                                  apps.ap_invoice_distributions_all aida,
                                                                  apps.ap_invoices_all pi,
                                                                  apps.pa_expenditures_all pea,
                                                                  apps.pa_expenditure_items_all peia,
                                                                  apps.pa_cost_distribution_lines_all pccdl
                                                            WHERE prda.requisition_line_id =
                                                                     prla.requisition_line_id
                                                                  AND prla.requisition_header_id =
                                                                         prha.requisition_header_id
                                                                  AND prda.distribution_id =
                                                                         pda.req_distribution_id(+)
                                                                  AND pla.po_line_id(+) =
                                                                         pda.po_line_id
                                                                  AND pla.po_header_id =
                                                                         pha.po_header_id(+)
                                                                  AND pda.po_distribution_id =
                                                                         aida.po_distribution_id
                                                                  AND aida.invoice_id =
                                                                         pi.invoice_id
                                                                  AND aida.po_distribution_id
                                                                         IS NOT NULL
                                                                  AND pi.invoice_id =
                                                                         pccdl.system_reference2
                                                                  AND aida.invoice_line_number =
                                                                         pccdl.system_reference3 
                                                                  AND pi.invoice_id =
                                                                         pea.orig_exp_txn_reference1
                                                                  AND peia.expenditure_item_id =
                                                                         pccdl.expenditure_item_id
                                                                  AND pccdl.line_num =
                                                                         1
                                                                  AND peia.expenditure_id =
                                                                         pea.expenditure_id
				                                                  AND pea.expenditure_id = 
                                                                         gea.expenditure_id
                                                                  AND peia.project_id =
                                                                         geia.project_id
                                                                  AND peia.task_id =
                                                                         geia.task_id
                                                                  AND pea.orig_exp_txn_reference1 =
                                                                         gea.orig_exp_txn_reference1
                                                                  AND pea.expenditure_group NOT LIKE
                                                                         'EEXB%'
                                                                  AND pea.orig_user_exp_txn_reference =
                                                                         gea.orig_user_exp_txn_reference))),
                                               NULL)
                                         WHEN gea.orig_exp_txn_reference1
                                                 IS NULL
                                              AND gea.orig_user_exp_txn_reference
                                                     IS NOT NULL
                                         THEN
                                            DECODE (
                                               SUBSTR (
                                                  gea.orig_user_exp_txn_reference,
                                                  1,
                                                  2),
                                               'TR', gea.orig_user_exp_txn_reference,
                                               DECODE (
                                                  SUBSTR (
                                                     gea.orig_user_exp_txn_reference,
                                                     1,
                                                     3),
                                                  'PAY', NULL,
                                                  NULL))
                                      END,
                     'AP INVOICE', DECODE (
                                      SUBSTR (
                                         gea.orig_user_exp_txn_reference,
                                         1,
                                         2),
                                      'TC', REPLACE (
                                               gea.orig_user_exp_txn_reference,
                                               'TC',
                                               'TR'),
                                      DECODE (
                                         (SELECT DISTINCT plt.line_type
                                            FROM apps.po_line_types plt,
                                                 apps.po_lines_all pla,
                                                 apps.po_distributions_all pda,
                                                 apps.ap_invoice_distributions_all aida,
                                                 apps.ap_invoices_all pi
                                           WHERE pda.po_distribution_id =
                                                    aida.po_distribution_id
                                                 AND pi.invoice_id =
                                                        gea.orig_exp_txn_reference1
                                                 AND plt.line_type = 'Travel'
                                                 AND plt.line_type_id =
                                                        pla.line_type_id
                                                 AND pla.po_line_id(+) =
                                                        pda.po_line_id
                                                 AND aida.invoice_line_number =
                                                        pcdl.system_reference3 
                                                 AND aida.invoice_id =
                                                        pi.invoice_id),
                                         'Travel', (SELECT DISTINCT
                                                           pda.req_header_reference_num
                                                      FROM apps.po_line_types plt,
                                                           apps.po_lines_all pla,
                                                           apps.po_distributions_all pda,
                                                           apps.ap_invoice_distributions_all aida,
                                                           apps.ap_invoices_all pi
                                                     WHERE pda.po_distribution_id =
                                                              aida.po_distribution_id
                                                           AND pi.invoice_id =
                                                                  gea.orig_exp_txn_reference1
                                                           AND plt.line_type =
                                                                  'Travel'
                                                           AND plt.line_type_id =
                                                                  pla.line_type_id
                                                           AND pla.po_line_id(+) =
                                                                  pda.po_line_id
                                                           AND aida.invoice_line_number =
                                                                  pcdl.system_reference3 
                                                           AND aida.invoice_id =
                                                                  pi.invoice_id),
                                         (SELECT prla.attribute1
                                            FROM apps.po_req_distributions_all prda,
                                                 apps.po_requisition_lines_all prla,
                                                 apps.po_requisition_headers_all prha,
                                                 apps.po_distributions_all pda,
                                                 apps.po_lines_all pla,
                                                 apps.po_headers_all pha,
                                                 apps.ap_invoice_distributions_all aida,
                                                 apps.ap_invoices_all pi
                                           WHERE prda.requisition_line_id =
                                                    prla.requisition_line_id
                                                 AND prla.requisition_header_id =
                                                        prha.requisition_header_id
                                                 AND prda.distribution_id =
                                                        pda.req_distribution_id(+)
                                                 AND pla.po_line_id(+) =
                                                        pda.po_line_id
                                                 AND pla.po_header_id =
                                                        pha.po_header_id(+)
                                                 AND pda.po_distribution_id =
                                                        aida.po_distribution_id
                                                 AND aida.invoice_id =
                                                        pi.invoice_id
                                                 AND aida.po_distribution_id
                                                        IS NOT NULL
                                                 AND pi.invoice_id =
                                                        geia.document_header_id
                                                 AND aida.invoice_distribution_id =
                                                        geia.document_distribution_id
                                                 AND pi.invoice_id =
                                                        gea.orig_exp_txn_reference1))),
                     'AP VARIANCE', DECODE (                                      
                                       SUBSTR (
                                          gea.orig_user_exp_txn_reference,
                                          1,
                                          2),
                                       'TC', REPLACE (
                                                gea.orig_user_exp_txn_reference,
                                                'TC',
                                                'TR'),
                                       DECODE (
                                          (SELECT DISTINCT plt.line_type
                                             FROM apps.po_line_types plt,
                                                  apps.po_lines_all pla,
                                                  apps.po_distributions_all pda,
                                                  apps.ap_invoice_distributions_all aida,
                                                  apps.ap_invoices_all pi
                                            WHERE pda.po_distribution_id =
                                                     aida.po_distribution_id
                                                  AND pi.invoice_id =
                                                         gea.orig_exp_txn_reference1
                                                  AND plt.line_type =
                                                         'Travel'
                                                  AND plt.line_type_id =
                                                         pla.line_type_id
                                                  AND pla.po_line_id(+) =
                                                         pda.po_line_id
                                                  AND aida.invoice_line_number =
                                                         pcdl.system_reference3
                                                  AND aida.invoice_id =
                                                         pi.invoice_id),
                                          'Travel', (SELECT DISTINCT
                                                            pda.req_header_reference_num
                                                       FROM apps.po_line_types plt,
                                                            apps.po_lines_all pla,
                                                            apps.po_distributions_all pda,
                                                            apps.ap_invoice_distributions_all aida,
                                                            apps.ap_invoices_all pi
                                                      WHERE pda.po_distribution_id =
                                                               aida.po_distribution_id
                                                            AND pi.invoice_id =
                                                                   gea.orig_exp_txn_reference1
                                                            AND plt.line_type =
                                                                   'Travel'
                                                            AND plt.line_type_id =
                                                                   pla.line_type_id
                                                            AND pla.po_line_id(+) =
                                                                   pda.po_line_id
                                                            AND aida.invoice_line_number =
                                                                   pcdl.system_reference3 
                                                            AND aida.invoice_id =
                                                                   pi.invoice_id),
                                          (SELECT prla.attribute1
                                             FROM apps.po_req_distributions_all prda,
                                                  apps.po_requisition_lines_all prla,
                                                  apps.po_requisition_headers_all prha,
                                                  apps.po_distributions_all pda,
                                                  apps.po_lines_all pla,
                                                  apps.po_headers_all pha,
                                                  apps.ap_invoice_distributions_all aida,
                                                  apps.ap_invoices_all pi
                                            WHERE prda.requisition_line_id =
                                                     prla.requisition_line_id
                                                  AND prla.requisition_header_id =
                                                         prha.requisition_header_id
                                                  AND prda.distribution_id =
                                                         pda.req_distribution_id(+)
                                                  AND pla.po_line_id(+) =
                                                         pda.po_line_id
                                                  AND pla.po_header_id =
                                                         pha.po_header_id(+)
                                                  AND pda.po_distribution_id =
                                                         aida.po_distribution_id
                                                  AND aida.invoice_id =
                                                         pi.invoice_id
                                                  AND aida.po_distribution_id
                                                         IS NOT NULL
                                                  AND pi.invoice_id =
                                                         geia.document_header_id 
                                                  AND aida.invoice_distribution_id =
                                                         geia.document_distribution_id
                                                  AND pi.invoice_id =
                                                         gea.orig_exp_txn_reference1))),
                     'AP ERV', DECODE (  
                                  SUBSTR (gea.orig_user_exp_txn_reference,
                                          1,
                                          2),
                                  'TC', REPLACE (
                                           gea.orig_user_exp_txn_reference,
                                           'TC',
                                           'TR'),
                                  DECODE (
                                     (SELECT DISTINCT plt.line_type
                                        FROM apps.po_line_types plt,
                                             apps.po_lines_all pla,
                                             apps.po_distributions_all pda,
                                             apps.ap_invoice_distributions_all aida,
                                             apps.ap_invoices_all pi
                                       WHERE pda.po_distribution_id =
                                                aida.po_distribution_id
                                             AND pi.invoice_id =
                                                    gea.orig_exp_txn_reference1
                                             AND plt.line_type = 'Travel'
                                             AND plt.line_type_id =
                                                    pla.line_type_id
                                             AND pla.po_line_id(+) =
                                                    pda.po_line_id
                                             AND aida.invoice_line_number =
                                                    pcdl.system_reference3
                                             AND aida.invoice_id =
                                                    pi.invoice_id),
                                     'Travel', (SELECT DISTINCT
                                                       pda.req_header_reference_num
                                                  FROM apps.po_line_types plt,
                                                       apps.po_lines_all pla,
                                                       apps.po_distributions_all pda,
                                                       apps.ap_invoice_distributions_all aida,
                                                       apps.ap_invoices_all pi
                                                 WHERE pda.po_distribution_id =
                                                          aida.po_distribution_id
                                                       AND pi.invoice_id =
                                                              gea.orig_exp_txn_reference1
                                                       AND plt.line_type =
                                                              'Travel'
                                                       AND plt.line_type_id =
                                                              pla.line_type_id
                                                       AND pla.po_line_id(+) =
                                                              pda.po_line_id
                                                       AND aida.invoice_line_number =
                                                              pcdl.system_reference3 
                                                       AND aida.invoice_id =
                                                              pi.invoice_id),
                                     (SELECT prla.attribute1
                                        FROM apps.po_req_distributions_all prda,
                                             apps.po_requisition_lines_all prla,
                                             apps.po_requisition_headers_all prha,
                                             apps.po_distributions_all pda,
                                             apps.po_lines_all pla,
                                             apps.po_headers_all pha,
                                             apps.ap_invoice_distributions_all aida,
                                             apps.ap_invoices_all pi
                                       WHERE prda.requisition_line_id =
                                                prla.requisition_line_id
                                             AND prla.requisition_header_id =
                                                    prha.requisition_header_id
                                             AND prda.distribution_id =
                                                    pda.req_distribution_id(+)
                                             AND pla.po_line_id(+) =
                                                    pda.po_line_id
                                             AND pla.po_header_id =
                                                    pha.po_header_id(+)
                                             AND pda.po_distribution_id =
                                                    aida.po_distribution_id
                                             AND aida.invoice_id =
                                                    pi.invoice_id
                                             AND aida.po_distribution_id
                                                    IS NOT NULL
                                             AND pi.invoice_id =
                                                    geia.document_header_id 
                                             AND aida.invoice_distribution_id =
                                                    geia.document_distribution_id 
                                             AND pi.invoice_id =
                                                    gea.orig_exp_txn_reference1))),
                     NULL)
                     registration_tr_number,
                  DECODE (
                     geia.transaction_source,
                     'AP INVOICE', 'AP',
                     'AP VARIANCE', 'AP', 
                     'AP ERV', 'AP', 
                     'GMSAEEXPBATCH', CASE
                                         WHEN gea.orig_exp_txn_reference1
                                                 IS NULL
                                              AND gea.orig_user_exp_txn_reference
                                                     IS NULL
                                         THEN
                                            'EXP'
                                         WHEN gea.orig_exp_txn_reference1
                                                 IS NULL
                                              AND gea.orig_user_exp_txn_reference
                                                     IS NOT NULL
                                         THEN
                                            'EXP'
                                         WHEN gea.orig_exp_txn_reference1
                                                 IS NOT NULL
                                              AND gea.orig_user_exp_txn_reference
                                                     IS NOT NULL
                                         THEN
                                            'AP'
                                      END,
                     gad.document_type)
                     document_type,
                  DECODE (
                     geia.transaction_source,
                     'AP INVOICE', gea.orig_user_exp_txn_reference,
                     'AP VARIANCE', gea.orig_user_exp_txn_reference, 
                     'AP ERV', gea.orig_user_exp_txn_reference, 
                     'GMSAEEXPBATCH', CASE
                                         WHEN gea.orig_exp_txn_reference1
                                                 IS NULL
                                              AND gea.orig_user_exp_txn_reference
                                                     IS NULL
                                         THEN
                                            gea.expenditure_group
                                         WHEN gea.orig_exp_txn_reference1
                                                 IS NOT NULL
                                              AND gea.orig_user_exp_txn_reference
                                                     IS NOT NULL
                                         THEN
                                            gea.orig_user_exp_txn_reference
                                         WHEN gea.orig_exp_txn_reference1
                                                 IS NULL
                                              AND gea.orig_user_exp_txn_reference
                                                     IS NOT NULL
                                         THEN
                                            DECODE (
                                               (SELECT COUNT (1)
                                                  FROM apps.pa_expenditures_all pea
                                                 WHERE EXISTS
                                                       (SELECT 1 
                                                          FROM apps.psp_summary_lines psp,
                                                                      apps.xxfin_eexp_lines_all_l1 l1
                                                         WHERE psp.summary_line_id =
                                                                  l1.attribute5
                                                               AND EXISTS
                                                                      (SELECT 1
                                                                         FROM apps.pa_expenditures_all
                                                                        WHERE expenditure_group LIKE
                                                                                 'EEXB%'
                                                                              AND SUBSTR (
                                                                                     orig_user_exp_txn_reference,
                                                                                     1,
                                                                                     3) =
                                                                                     'PAY'
                                                                              AND orig_user_exp_txn_reference =
                                                                                     gea.orig_user_exp_txn_reference
                                                                              AND orig_exp_txn_reference3 =
                                                                                     l1.exp_line_id)
                                                               AND l1.attribute5
                                                                      IS NOT NULL)
                                                       AND expenditure_id =
                                                              pea.expenditure_id), 
                                               1, (SELECT expenditure_group
                                                     FROM apps.pa_expenditures_all
                                                    WHERE expenditure_id =
                                                             (SELECT DISTINCT
                                                                     expenditure_id
                                                                FROM apps.psp_summary_lines psp,
                                                                     apps.xxfin_eexp_lines_all_l1 l1
                                                               WHERE psp.summary_line_id =
                                                                        l1.attribute5
                                                                     AND EXISTS
                                                                            (SELECT 1
                                                                               FROM apps.pa_expenditures_all
                                                                              WHERE expenditure_group LIKE
                                                                                       'EEXB%'
                                                                                    AND SUBSTR (
                                                                                           orig_user_exp_txn_reference,
                                                                                           1,
                                                                                           3) =
                                                                                           'PAY'
                                                                                    AND orig_user_exp_txn_reference =
                                                                                           gea.orig_user_exp_txn_reference
                                                                                    AND orig_exp_txn_reference3 =
                                                                                           l1.exp_line_id)
                                                                     AND l1.attribute5
                                                                            IS NOT NULL)),
                                               gea.orig_user_exp_txn_reference)
                                      END,
                     gea.expenditure_group)
                     cmt_number,
                  geia.expenditure_type,
                  geia.expenditure_item_date,
                  NULL need_by_date,
                  pcdl.gl_period_name gl_period,
                  NULL status,
                  gad.raw_cost amount,
                  DECODE (
                     gea.description,
                     NULL, (SELECT expenditure_comment
                              FROM apps.pa_expenditure_comments
                             WHERE expenditure_item_id =
                                      geia.expenditure_item_id),
                     gea.description)
                     description,
                  pcdl.gl_date,
                  TO_CHAR (
                     NVL (gea.incurred_by_organization_id,
                          geia.override_to_organization_id))
                     organization_id,
                  gad.document_type document,
				  gad.AWARD_SET_ID
             FROM apps.gms_award_distributions gad,
			      apps.pa_projects_all ppa,
                  apps.pa_tasks t,
                  apps.pa_expenditure_items_all geia,
                  apps.pa_expenditures_all gea,
                  apps.pa_cost_distribution_lines_all pcdl
            WHERE     gad.document_type = 'EXP'
                  AND gad.task_id = t.task_id
				  AND gad.project_id = ppa.project_id
				  AND ppa.project_id = t.project_id
				  AND ppa.START_DATE >= '01-JAN-2022'
                  AND gad.expenditure_item_id = geia.expenditure_item_id
                  AND geia.expenditure_id = gea.expenditure_id
                  AND geia.expenditure_item_id = pcdl.expenditure_item_id
                  AND gad.cdl_line_num = pcdl.line_num
                  AND pcdl.line_num = 1
                  AND gad.adl_status='A') ex