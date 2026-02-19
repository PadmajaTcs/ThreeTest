package com.workday.custom.aunit.int316.utilities.ssk118;

import java.io.OutputStream;

import javax.xml.stream.XMLStreamWriter;

import com.capeclear.xml.utils.XmlUtils;

public class DataGenerator {
	private int uniqueRecordCounter;
	
	public DataGenerator() {
		super();
	}
	
	public void generateSimpleSchemaData(XMLStreamWriter streamWriter, int totalRows, String importName) throws Exception {
//		XMLStreamWriter streamWriter = XmlUtils.getXMLOutputFactory().createXMLStreamWriter(out);
		
		switch(importName) {
			case "Import_Reported_Time_Blocks_Request":
				createDocumentForPayload(streamWriter, totalRows, new IContentGenerator() {
					@Override
					public void createData(XMLStreamWriter streamWriter, int totalRows, String nsAlias, String nsURI) throws Exception {
						createImportReportedTimeBlocksRequest(streamWriter, totalRows, nsAlias, nsURI);
					}
				});
				break;
			case "Import_Accounting_Journal_Request":
				createDocumentForPayload(streamWriter, totalRows, new IContentGenerator() {
					@Override
					public void createData(XMLStreamWriter streamWriter, int totalRows, String nsAlias, String nsURI) throws Exception {
						createImportAccountingJournalRequest(streamWriter, totalRows, nsAlias, nsURI);
					}
				});
				break;
			default:
				break;
		}

		streamWriter.close();
	}

	private void createDocumentForPayload(XMLStreamWriter streamWriter, int totalRows, IContentGenerator contentProducer) throws Exception {
		String nsAlias = "wd";
		String nsURI = "urn:com.workday/bsvc";
		
		streamWriter.writeStartDocument("UTF-8", "1.0");
//		streamWriter.setPrefix(nsAlias, nsURI);
		
		createRootForPayload(streamWriter, totalRows, nsAlias, nsURI, contentProducer);

		streamWriter.writeEndDocument();
		streamWriter.flush();
	}

	private void createRootForPayload(XMLStreamWriter streamWriter, int totalRows, String nsAlias, String nsURI, IContentGenerator contentProducer) throws Exception {
		streamWriter.writeStartElement("Results");
		
		createImportProcessMessages(streamWriter, totalRows, nsAlias, nsURI);
		contentProducer.createData(streamWriter, totalRows, nsAlias, nsURI);
		
		streamWriter.writeEndElement();	//Results
		streamWriter.flush();
	}

	private void createImportProcessMessages(XMLStreamWriter streamWriter, int totalRows, String nsAlias, String nsURI) throws Exception {
		streamWriter.writeStartElement(nsAlias, "Import_Process_Messages", nsURI);

		for (int x = 1; x <= totalRows; x++) {
			streamWriter.writeStartElement(nsAlias, "Import_Process_Message", nsURI);
			
			streamWriter.writeStartElement(nsAlias, "Import_Process_Message_Reference", nsURI);
			streamWriter.writeStartElement(nsAlias, "ID", nsURI);
			streamWriter.writeAttribute(nsAlias, nsURI, "type", "WID");
			streamWriter.writeCharacters("WID-" + String.valueOf(uniqueRecordCounter++));
			streamWriter.writeEndElement();	//wd:ID
			streamWriter.writeEndElement();	//Import_Process_Message_Reference

			streamWriter.writeStartElement(nsAlias, "Import_Process_Message_Data", nsURI);
			streamWriter.writeStartElement(nsAlias, "Timestamp", nsURI);
			streamWriter.writeCharacters("2023-04-07T00:11:01.488-04:00");
			streamWriter.writeEndElement();	//Timestamp
			streamWriter.writeStartElement(nsAlias, "Severity", nsURI);
			streamWriter.writeCharacters("Error");
			streamWriter.writeEndElement();	//Severity
			streamWriter.writeStartElement(nsAlias, "Message_Summary", nsURI);
			streamWriter.writeCharacters("Error Message Number " + String.valueOf(x));
			streamWriter.writeEndElement();	//Message_Summary
			streamWriter.writeStartElement(nsAlias, "Line_Number", nsURI);
			streamWriter.writeCharacters(String.valueOf(x));
			streamWriter.writeEndElement();	//Line_Number
			streamWriter.writeEndElement();	//Import_Process_Message_Data

			streamWriter.writeEndElement();	//wd:Import_Process_Message
			streamWriter.flush();
		}
		
		streamWriter.writeEndElement();	//wd:Import_Process_Messages
		streamWriter.flush();
	}

	private void createImportReportedTimeBlocksRequest(XMLStreamWriter streamWriter, int totalRows, String nsAlias, String nsURI) throws Exception {
		streamWriter.writeStartElement(nsAlias, "Import_Reported_Time_Blocks_Request", nsURI);

		for (int x = 1; x <= totalRows; x++) {
			streamWriter.writeStartElement(nsAlias, "Reported_Time_Block_Data", nsURI);
			
			streamWriter.writeStartElement(nsAlias, "Worker_Reference", nsURI);
			streamWriter.writeStartElement(nsAlias, "ID", nsURI);
			streamWriter.writeAttribute(nsAlias, nsURI, "type", "Employee_ID");
			streamWriter.writeCharacters("EE_" + String.valueOf(x));
			streamWriter.writeEndElement();	//wd:ID
			streamWriter.writeEndElement();	//Worker_Reference

			streamWriter.writeStartElement(nsAlias, "ID", nsURI);
			streamWriter.writeCharacters("RTB_" + String.valueOf(x));
			streamWriter.writeEndElement();	//ID

			streamWriter.writeStartElement(nsAlias, "Time_Entry_Code_Reference", nsURI);
			streamWriter.writeStartElement(nsAlias, "ID", nsURI);
			streamWriter.writeAttribute(nsAlias, nsURI, "type", "Time_Code_Reference_ID");
			streamWriter.writeCharacters("TCR_" + String.valueOf(x));
			streamWriter.writeEndElement();	//wd:ID
			streamWriter.writeEndElement();	//Time_Entry_Code_Reference

			streamWriter.writeStartElement(nsAlias, "Date", nsURI);
			streamWriter.writeCharacters("2023-04-07");
			streamWriter.writeEndElement();	//Date

			streamWriter.writeStartElement(nsAlias, "Quantity", nsURI);
			streamWriter.writeCharacters(String.valueOf(x));
			streamWriter.writeEndElement();	//Quantity

			streamWriter.writeStartElement(nsAlias, "Position_Reference", nsURI);
			streamWriter.writeStartElement(nsAlias, "ID", nsURI);
			streamWriter.writeAttribute(nsAlias, nsURI, "type", "Position_ID");
			streamWriter.writeCharacters("POS_" + String.valueOf(x));
			streamWriter.writeEndElement();	//wd:ID
			streamWriter.writeEndElement();	//Position_Reference

			streamWriter.writeEndElement();	//Reported_Time_Block_Data
			streamWriter.flush();
		}
		
		streamWriter.writeEndElement();	//Import_Reported_Time_Blocks_Request
		streamWriter.flush();
	}

	private void createImportAccountingJournalRequest(XMLStreamWriter streamWriter, int totalRows, String nsAlias, String nsURI) throws Exception {
		streamWriter.writeStartElement(nsAlias, "Import_Accounting_Journal_Request", nsURI);

		streamWriter.writeStartElement(nsAlias, "Accounting_Journal_Reference", nsURI);
		streamWriter.writeStartElement(nsAlias, "ID", nsURI);
		streamWriter.writeAttribute(nsAlias, nsURI, "type", "Accounting_Journal_ID");
		streamWriter.writeCharacters("AJR");
		streamWriter.writeEndElement();	//wd:ID
		streamWriter.writeEndElement();	//Accounting_Journal_Reference
		
		streamWriter.writeStartElement(nsAlias, "Accounting_Journal_Data", nsURI);

		streamWriter.writeStartElement(nsAlias, "Company_Reference", nsURI);
		streamWriter.writeStartElement(nsAlias, "ID", nsURI);
		streamWriter.writeAttribute(nsAlias, nsURI, "type", "Company_Reference_ID");
		streamWriter.writeCharacters("CR");
		streamWriter.writeEndElement();	//wd:ID
		streamWriter.writeEndElement();	//Company_Reference
		
		streamWriter.writeStartElement(nsAlias, "Currency_Reference", nsURI);
		streamWriter.writeStartElement(nsAlias, "ID", nsURI);
		streamWriter.writeAttribute(nsAlias, nsURI, "type", "Currency_ID");
		streamWriter.writeCharacters("USD");
		streamWriter.writeEndElement();	//wd:ID
		streamWriter.writeEndElement();	//Currency_Reference
		
		streamWriter.writeStartElement(nsAlias, "Ledger_Type_Reference", nsURI);
		streamWriter.writeStartElement(nsAlias, "ID", nsURI);
		streamWriter.writeAttribute(nsAlias, nsURI, "type", "Ledger_Type_ID");
		streamWriter.writeCharacters("LTR");
		streamWriter.writeEndElement();	//wd:ID
		streamWriter.writeEndElement();	//Ledger_Type_Reference
		
		streamWriter.writeStartElement(nsAlias, "Accounting_Date", nsURI);
		streamWriter.writeCharacters("2023-04-07");
		streamWriter.writeEndElement();	//Accounting_Date

		streamWriter.writeStartElement(nsAlias, "Journal_Source_Reference", nsURI);
		streamWriter.writeStartElement(nsAlias, "ID", nsURI);
		streamWriter.writeAttribute(nsAlias, nsURI, "type", "Journal_Source_ID");
		streamWriter.writeCharacters("JSR");
		streamWriter.writeEndElement();	//wd:ID
		streamWriter.writeEndElement();	//Journal_Source_Reference

		for (int x = 1; x <= totalRows; x++) {
			streamWriter.writeStartElement(nsAlias, "Journal_Entry_Line_Replacement_Data", nsURI);
			
			streamWriter.writeStartElement(nsAlias, "Line_Order", nsURI);
			streamWriter.writeCharacters(String.valueOf(x));
			streamWriter.writeEndElement();	//Line_Order

			streamWriter.writeStartElement(nsAlias, "Ledger_Account_Reference", nsURI);
			streamWriter.writeStartElement(nsAlias, "ID", nsURI);
			streamWriter.writeAttribute(nsAlias, nsURI, "type", "Ledger_Account_ID");
			streamWriter.writeAttribute(nsAlias, nsURI, "parent_id", "idAccountSet");
			streamWriter.writeAttribute(nsAlias, nsURI, "parent_type", "Account_Set_ID");
			streamWriter.writeCharacters("LAR_" + String.valueOf(x));
			streamWriter.writeEndElement();	//wd:ID
			streamWriter.writeEndElement();	//Ledger_Account_Reference

			streamWriter.writeStartElement(nsAlias, "Debit_Amount", nsURI);
			streamWriter.writeCharacters("1.00");
			streamWriter.writeEndElement();	//Debit_Amount

			streamWriter.writeStartElement(nsAlias, "Currency_Reference", nsURI);
			streamWriter.writeStartElement(nsAlias, "ID", nsURI);
			streamWriter.writeAttribute(nsAlias, nsURI, "type", "Currency_ID");
			streamWriter.writeCharacters("USD");
			streamWriter.writeEndElement();	//wd:ID
			streamWriter.writeEndElement();	//Currency_Reference

			streamWriter.writeEndElement();	//Journal_Entry_Line_Replacement_Data
			streamWriter.flush();
		}
		
		streamWriter.writeEndElement();	//Accounting_Journal_Data
		
		streamWriter.writeEndElement();	//Import_Accounting_Journal_Request
		streamWriter.flush();
	}

	private interface IContentGenerator {
		void createData(XMLStreamWriter streamWriter, int totalRows, String nsAlias, String nsURI) throws Exception;
	}
}
