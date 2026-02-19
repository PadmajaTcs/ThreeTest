package com.workday.custom.int343b.ssk177.io;

import java.io.OutputStream;

import com.workday.custom.int343b.ssk177.utils.HttpResponse;

public interface IS3Uploader {

	public HttpResponse upload(OutputStream responseStream) throws Exception;
}
