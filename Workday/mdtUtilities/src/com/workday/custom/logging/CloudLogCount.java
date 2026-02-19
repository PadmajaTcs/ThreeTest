package com.workday.custom.logging;

import java.util.HashMap;
import java.util.Map;

/**
 * Maintains a count of the number of messages output at each log level
 * 
 * @author Doug Lee
 *
 */
public class CloudLogCount {
	Map<CloudLogLevel,MutableCount>	levelCount = new HashMap<CloudLogLevel,MutableCount>();
	
	public CloudLogCount() {
		levelCount.put( CloudLogLevel.debug, new MutableCount() );
		levelCount.put( CloudLogLevel.info, new MutableCount() );
		levelCount.put( CloudLogLevel.warn, new MutableCount() );
		levelCount.put( CloudLogLevel.error, new MutableCount() );
		levelCount.put( CloudLogLevel.fatal, new MutableCount() );
	}
	
	public int getCount(String level) {
		return levelCount.get( CloudLogLevel.parse(level)).getValue();
	}
	
	public int getCount(CloudLogLevel level) {
		return levelCount.get( level ).getValue();
	}
	
	public int increment(CloudLogLevel level) {
		return levelCount.get( level ).increment();
	}
	
	static class MutableCount {
		int count;
		MutableCount() {
			count = 0;
		}
		
		int increment() {
			return ++count;
		}
		
		int getValue() {
			return count;
		}
		
		@Override
		public String toString() {
			return Integer.toString( count );
		}
	}

}
