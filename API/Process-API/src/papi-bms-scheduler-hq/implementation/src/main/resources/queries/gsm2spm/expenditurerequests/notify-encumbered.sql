SELECT
    (DECODE (document_type,
                  'EXP', 'Manual Expenditure',
                  'ENC', 'Manual Encumbrance',
                  'REQ', 'Requisition',
                  'PO', 'Purchase Order',
                  'AP', 'Supplier Invoice',
                  NULL))||' '||AWARD_SET_ID NAME,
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
    encumbrance amount,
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
FROM
    (
        SELECT
            pexp.document_type,			
            pexp.task_id                  task_id,
            pexp.project_id               project_id,
            pexp.award_id                 award_id,
            pexp.raw_cost                 encumbrance,
            peia.encumbrance_item_date    expenditure_item_date,
            nvl(gea.incurred_by_organization_id, peia.override_to_organization_id) organization_id,
            peia.transaction_source,
            gea.encumbrance_group         cmt_number,
            NULL registration_tr_number,
            peia.encumbrance_item_date    gl_date,
            NULL gl_period,
            NULL need_by_date,
            nvl(gea.description, peia.encumbrance_comment) description,
            peia.encumbrance_type         expenditure_type,
            peia.incurred_by_person_id    emp_suppl_id,
            gea.encumbrance_status_code   status,
			pexp.AWARD_SET_ID,
			pexp.last_updated_by
        FROM
            apps.gms_award_distributions     pexp,
            apps.pa_projects_all        ppa,
            apps.pa_tasks                    pt,
            apps.gms_encumbrance_items_all   peia,
            apps.gms_encumbrances_all        gea
        WHERE
            pexp.task_id = pt.task_id
            AND pexp.expenditure_item_id = peia.encumbrance_item_id
            AND pexp.document_type IN ('ENC')
            AND pexp.adl_status = 'A'
            AND pexp.fc_status = 'A'
            AND nvl(pexp.reversed_flag, 'N') = 'N'
            AND peia.encumbrance_id = gea.encumbrance_id
            AND ppa.project_id = pexp.project_id
            AND EXTRACT(YEAR FROM ppa.start_date) >= 2022
        UNION ALL
        SELECT
            document_type,
            pexp.task_id                       task_id,
            pexp.project_id,
            pexp.award_id                      award_id,
            pexp.burdenable_raw_cost           encumbrance,
            prda.expenditure_item_date         expenditure_item_date,
            prda.expenditure_organization_id   organization_id,
            NULL transaction_source,
            prha.segment1                      cmt_number,
            prla.attribute1                    registration_tr_number,
            prda.gl_encumbered_date            gl_date,
            prda.gl_encumbered_period_name     gl_period,
            prla.need_by_date                  need_by_date,
            prha.description                   description,
            prda.expenditure_type              expenditure_type,
            prla.vendor_id                     emp_suppl_id,
            prha.authorization_status          status,
			pexp.AWARD_SET_ID,
			pexp.last_updated_by
        FROM
            apps.gms_award_distributions      pexp,
            apps.pa_projects_all         ppa,
            apps.po_req_distributions_all     prda,
            apps.po_requisition_lines_all     prla,
            apps.po_requisition_headers_all   prha
        WHERE
            prda.award_id = pexp.award_set_id
            AND pexp.document_type = 'REQ'
            AND pexp.adl_status = 'A'
            AND pexp.fc_status = 'A'
            AND prda.requisition_line_id = prla.requisition_line_id
            AND prla.requisition_header_id = prha.requisition_header_id
            AND ppa.project_id = pexp.project_id
            AND EXTRACT(YEAR FROM ppa.start_date) >= 2022
        UNION ALL
        SELECT
            document_type,
            pexp.task_id                      task_id,
            pexp.project_id,
            pexp.award_id                     award_id,
            pexp.burdenable_raw_cost          encumbrance,
            pda.expenditure_item_date         expenditure_item_date,
            pda.expenditure_organization_id   organization_id,
            NULL transaction_source,
            pha.segment1                      cmt_number,
            decode(pda.req_header_reference_num, NULL,(
                SELECT DISTINCT
                    pqla.attribute1
                FROM
                    apps.po_requisition_lines_all     pqla,
					apps.po_requisition_headers_all   prha
                WHERE
                    prha.requisition_header_id = pqla.requisition_header_id
                    AND requisition_line_id IN(
                        SELECT DISTINCT
                            (a.requisition_line_id)
                        FROM
                            apps.po_req_distributions_all a
                        WHERE
                            a.distribution_id = pda.req_distribution_id
                    )
            ), pda.req_header_reference_num) registration_tr_number,
            pda.gl_encumbered_date            gl_date,
            pda.gl_encumbered_period_name     gl_period,
            NULL need_by_date,
            pha.comments                      description,
            pda.expenditure_type              expenditure_type,
            pha.vendor_id                     emp_suppl_id,
            pha.authorization_status          status,                  
			pexp.AWARD_SET_ID,
			pexp.last_updated_by
        FROM
            apps.gms_award_distributions   pexp,
            apps.pa_projects_all      ppa,
            apps.po_distributions_all      pda,
            apps.po_lines_all              pla,
            apps.po_headers_all            pha
        WHERE
            pexp.po_distribution_id = pda.po_distribution_id
            AND pexp.document_type = 'PO'
            AND pexp.adl_status = 'A'
            AND pexp.fc_status = 'A'
            AND pda.po_line_id = pla.po_line_id
            AND pla.po_header_id = pha.po_header_id
            AND ppa.project_id = pexp.project_id
            AND EXTRACT(YEAR FROM ppa.start_date) >= 2022
        UNION ALL
        SELECT
            document_type,
            pexp.task_id                       task_id,
            pexp.project_id,
            pexp.award_id                      award_id,
            pexp.burdenable_raw_cost           encumbrance,
            aida.expenditure_item_date         expenditure_item_date,
            aida.expenditure_organization_id   organization_id,
            NULL transaction_source,
            pi.invoice_num,
            decode(pda.req_header_reference_num, NULL,(
                SELECT DISTINCT
                    pqla.attribute1
                FROM
                    apps.po_requisition_lines_all     pqla,
					apps.po_requisition_headers_all   prha
                WHERE
                    prha.requisition_header_id = pqla.requisition_header_id
                    AND requisition_line_id IN(
                        SELECT DISTINCT
                            a.requisition_line_id
                        FROM
                            apps.po_req_distributions_all a
                        WHERE
                            a.distribution_id = pda.req_distribution_id
                    )
            ), pda.req_header_reference_num) registration_tr_number,
            aida.accounting_date               gl_date,
            aida.period_name                   gl_period,
            NULL need_by_date,
            pi.description                     description,
            aida.expenditure_type              expenditure_type,
            pi.vendor_id                       emp_suppl_id,
            pi.approval_status                 status,
			pexp.AWARD_SET_ID,
			pexp.last_updated_by
        FROM
            apps.gms_award_distributions        pexp,
            apps.pa_projects_all           ppa,
            apps.ap_invoice_distributions_all   aida,
            apps.ap_invoices_all                pi,
            apps.po_distributions_all           pda
        WHERE
            aida.award_id = pexp.award_set_id
            AND pexp.document_type = 'AP'
            AND pexp.adl_status = 'A'
            AND pexp.fc_status = 'A'
            AND aida.invoice_id = pi.invoice_id
            AND aida.po_distribution_id = pda.po_distribution_id (+)
            AND ppa.project_id = pexp.project_id
            AND EXTRACT(YEAR FROM ppa.start_date) >= 2022
    )
--WHERE ROWNUM <= 1