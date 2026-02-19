package com.workday.custom.logging;

import java.util.ArrayDeque;
import java.util.Deque;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;

public class CloudLogGroupIterator implements Iterator<CloudLogAdapter>  {
	Deque<Iterator<CloudLogAdapter>>		iterators = new ArrayDeque<Iterator<CloudLogAdapter>>();
	Iterator<CloudLogAdapter>	current = null;
	
	/**
	 * 
	 * @param itr_list Note that we use a raw type here for the List containing the iterators so that the value can be provided by MVEL
	 */
	
	@SuppressWarnings("unchecked")
	public CloudLogGroupIterator( @SuppressWarnings("rawtypes") List itr_list ) {
		for(Object o:itr_list) {
			if ( o != null ) {
				if ( o instanceof Iterator<?> ) {
					Iterator<CloudLogAdapter> itr = (Iterator<CloudLogAdapter>)o;
					if ( itr.hasNext() ) {
						iterators.addLast( (Iterator<CloudLogAdapter>)o);
					}
				}
				else {
					throw new java.lang.IllegalArgumentException("Received class of " + o.getClass().getName() + ".  An instance of Iterator<CloudLogAdapter> is required"); 
				}
			}
		}
		if ( iterators.size() > 0) {
			current = iterators.remove();
		}
		
	}

	@Override
	public boolean hasNext() {
		return ( current != null ) && current.hasNext();
	}

	@Override
	public CloudLogAdapter next() {
		if ( current == null ) {
			throw new NoSuchElementException("No more messages are available");
		}
		
		CloudLogAdapter next = current.next();
		if ( !current.hasNext() ) {
			current = ( iterators.size() > 0 ) ? iterators.remove() : null;
		}
		
		return next;
	}
	
	

}
