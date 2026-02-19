package com.workday.zipper;

import static com.capeclear.assembly.annotation.Component.Type.mediation;


import java.io.InputStream;
import java.io.OutputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

import javax.xml.transform.Source;

import com.capeclear.activation.DataHandlerFactory;
import com.capeclear.assembly.annotation.Component;
import com.capeclear.assembly.annotation.Property;
import com.capeclear.assembly.annotation.Property.Edit;
import com.capeclear.assembly.impl.AssemblyUtils;
import com.capeclear.capeconnect.attachments.io.FileBackedManagedData;
import com.capeclear.mediation.MediationContext;
import com.capeclear.mediation.aggregation.AggregationCollater;
import com.capeclear.mediation.impl.DataHandlerSource;
import com.capeclear.transport.impl.MimeTypeToFileExtMap;
import com.capeclear.utils.io.IOUtils;
import com.capeclear.mediation.impl.cc.MediationTube;

@Component(name = "ZipFileCollater", type = mediation, toolTip = "Aggregate multiple messages into ZIP", scope = "prototype")
public class CustomZip
    extends AggregationCollater {

    public static final String PROP_MESSAGE_DATA = "wd.zip.collator.data.";

    public static final String PROP_CUM_ENTRY_SIZE = "wd.zip.collator.cumsize.";

    private static final String ZIP_MIME_TYPE = "application/zip";

    private static final String DEFAULT_ENTRY_NAME = "message";

    protected FileBackedManagedData managedData;

    private ZipOutputStream zos;

    private Long cumEntrySize;

    private long aggregationCount;

    private MimeTypeToFileExtMap mimeMap;

    private String messageEntityName;

    @Override
    //executes 2nd
    public void aggregateMessage(final MediationContext mediationContext)
            throws Exception {
    	
    	MediationContext ctx = MediationTube.getCurrentMediationContext();
        String fileName = ctx.getProperty("MessageEntityName").toString();
        final InputStream is = (InputStream) mediationContext.getMessage().getMessagePart(0, InputStream.class);
        final String messageMimeType = mediationContext.getMessage().getMimeType(0);

        try {
            String entryName = AssemblyUtils.evaluateTemplateWhereNecessary(mediationContext, fileName);
            if (entryName == null || entryName.trim().length() == 0) {
                entryName = DEFAULT_ENTRY_NAME + this.aggregationCount;
                final String suffix = this.mimeMap.getExtension(messageMimeType);
                if (suffix != null & suffix.length() != 0) {
                    // add a suffix if it can be determined from messageMimeType
                    entryName += ".zip";
                }
            }
            final ZipEntry thisEntry = new ZipEntry(entryName);
            this.zos.putNextEntry(thisEntry);
            IOUtils.readWriteStreams(is, this.zos, 20000);
            this.zos.closeEntry();
            this.cumEntrySize = this.cumEntrySize + thisEntry.getCompressedSize();
            mediationContext.setProperty(PROP_CUM_ENTRY_SIZE + this.parentId, this.cumEntrySize);
        }
        catch (final Exception e) {
            throw new RuntimeException("Error occurred while constructing new ZIP Entry: " + e.getMessage(), e);
        }
        finally {
            IOUtils.closeInputStream(is);
        }

        this.aggregationCount++;
    }

    @Override
    //executes 1st
    public void createAggregatedMessage(final MediationContext mediationContext)
            throws Exception {

        this.managedData = new FileBackedManagedData(ZIP_MIME_TYPE);
        this.managedData.setLongLived(true);
        mediationContext.addDisposable(this.managedData);
        mediationContext.setProperty(PROP_MESSAGE_DATA + this.parentId, this.managedData);
        this.zos = new ZipOutputStream(this.managedData.getOutputStream());

        this.aggregationCount = 0;
        this.cumEntrySize = new Long(0);

        mediationContext.setProperty(PROP_CUM_ENTRY_SIZE + this.parentId, this.cumEntrySize);

        this.mimeMap = MimeTypeToFileExtMap.getInstance();
    }

    @Override
    //executes 3rd
    public Source getAggregatedMessageAsSource(final MediationContext mediationContext)
            throws Exception {

        this.zos.flush();
        this.zos.close();
        this.managedData.setLongLived(false);
        this.zos = null;

        mediationContext.removeProperty(PROP_MESSAGE_DATA + this.parentId);
        mediationContext.setProperty(PROP_CUM_ENTRY_SIZE + this.parentId, new Long(0));

        try {
            return new DataHandlerSource(DataHandlerFactory.createDataHandler(this.managedData.getDataSource()));
        }
        finally {
            this.managedData = null;
        }
    }

    public String getMessageEntityName() {
        return this.messageEntityName;
    }

    public void setMessageEntityName(final String messageEntityName) {
        this.messageEntityName = messageEntityName;
    }
    

}