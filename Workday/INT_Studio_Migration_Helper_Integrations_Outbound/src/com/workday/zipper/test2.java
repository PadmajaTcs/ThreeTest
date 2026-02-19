package com.workday.zipper;

import javax.xml.transform.Source;

import com.capeclear.mediation.MediationContext;
import com.capeclear.mediation.aggregation.AggregationCollater;

/**
 * Custom Aggregation Collater implementation.
 *
 * <p>Defines how mediation messages received by an aggregator will be
 * concatenated. For example, XML messages will need to wrap the concatenated
 * XML split messages into a new root XML element.</p> 
 * 
 * <p>First, {@link #createAggregatedMessage(MediationContext)} is called.
 * Then one or more times {@link #aggregateMessage(MediationContext)} is called.
 * At the end {@link #getAggregatedMessageAsSource()} is called to obtain the
 * aggregated content.</p> 
 */
public class test2 extends AggregationCollater {

    /**
     * Create a new aggregated batch.
     * 
     * @param firstSplitMessage context of the first message received by the aggregator
     */
    @Override
    public void createAggregatedMessage(MediationContext firstSplitMessage) throws Exception {
    

    }
    
    /**
     * Called each time a message is added to the current aggregator batch.
     * 
     * @param splitMessage context of the current message received by the aggregator
     */
    @Override
    public void aggregateMessage(MediationContext splitMessage) throws Exception {

    }

    /**
     * Called when the batch is closed. Must return the aggregated content.
     *
     * @return a <code>Source</code> containing the aggregated message  
     */
    @Override 
    public Source getAggregatedMessageAsSource(MediationContext aggregatedContext) throws Exception {
        return null;
    }

}
