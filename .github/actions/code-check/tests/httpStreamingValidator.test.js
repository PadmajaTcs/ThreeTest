const fs = require("fs").promises;
const core = require("@actions/core");
const {
  HttpStreamingValidator,
} = require("../httpStreamingValidator/httpStreamingValidator");

jest.mock("fs", () => ({
  promises: {
    readFile: jest.fn(),
  },
}));

jest.mock("@actions/core", () => ({
  warning: jest.fn(),
  error: jest.fn(),
  notice: jest.fn(),
  info: jest.fn(),
}));

describe("HttpStreamingValidator (request-only streaming policy)", () => {
  beforeEach(() => {
    jest.clearAllMocks();
  });

  it('passes when request has streaming="true" and outputMimeType is set; config has streaming="true"', async () => {
    fs.readFile.mockResolvedValue(`
      <mule>
        <http:request-config streaming="true"/>
        <http:request streaming="true" outputMimeType="application/xml; streaming=true"/>
      </mule>
    `);

    const result = await HttpStreamingValidator.hasHttpStreamingValidationFailures(["a.xml"]);
    expect(result).toBe(false);
    expect(core.error).not.toHaveBeenCalled();
  });

  it("passes when streaming attribute is missing on both config and request (no streaming used)", async () => {
    fs.readFile.mockResolvedValue(`
      <mule>
        <http:request-config/>
        <http:request/>
      </mule>
    `);

    const result = await HttpStreamingValidator.hasHttpStreamingValidationFailures(["b.xml"]);
    expect(result).toBe(false);
    expect(core.error).not.toHaveBeenCalled();
  });

  it('fails when request has streaming="true" but outputMimeType is missing', async () => {
    fs.readFile.mockResolvedValue(`
      <mule>
        <http:request-config/>
        <http:request streaming="true"/>
      </mule>
    `);

    const result = await HttpStreamingValidator.hasHttpStreamingValidationFailures(["c.xml"]);
    expect(result).toBe(true);
    expect(core.error).toHaveBeenCalledWith(
      expect.stringContaining('has streaming="true" but no outputMimeType set')
    );
  });

  it('fails when request has streaming="false" even if outputMimeType is set', async () => {
    fs.readFile.mockResolvedValue(`
      <mule>
        <http:request-config/>
        <http:request streaming="false" outputMimeType="application/json"/>
      </mule>
    `);

    const result = await HttpStreamingValidator.hasHttpStreamingValidationFailures(["d.xml"]);
    expect(result).toBe(true);
    expect(core.error).toHaveBeenCalledWith(
      expect.stringContaining('has streaming="false" which is not allowed')
    );
  });

  it("passes for config with streaming=false (configs are lenient)", async () => {
    fs.readFile.mockResolvedValue(`
      <mule>
        <http:request-config streaming="false"/>
        <http:request/>
      </mule>
    `);

    const result = await HttpStreamingValidator.hasHttpStreamingValidationFailures(["e.xml"]);
    expect(result).toBe(false);
    expect(core.error).not.toHaveBeenCalled();
  });

  it("fails when config has invalid streaming value", async () => {
    fs.readFile.mockResolvedValue(`
      <mule>
        <http:request-config streaming="maybe"/>
        <http:request/>
      </mule>
    `);

    const result = await HttpStreamingValidator.hasHttpStreamingValidationFailures(["f.xml"]);
    expect(result).toBe(true);
    expect(core.error).toHaveBeenCalledWith(
      expect.stringContaining('Invalid streaming value')
    );
  });

  it("fails when request has invalid streaming value", async () => {
    fs.readFile.mockResolvedValue(`
      <mule>
        <http:request-config/>
        <http:request streaming="yes"/>
      </mule>
    `);

    const result = await HttpStreamingValidator.hasHttpStreamingValidationFailures(["g.xml"]);
    expect(result).toBe(true);
    expect(core.error).toHaveBeenCalledWith(
      expect.stringContaining('Invalid streaming value')
    );
  });

  it("fails when XML read/parsing throws", async () => {
    fs.readFile.mockRejectedValue(new Error("File not found"));

    const result = await HttpStreamingValidator.hasHttpStreamingValidationFailures(["missing.xml"]);
    expect(result).toBe(true);
    expect(core.error).toHaveBeenCalledWith(expect.stringContaining("Error processing"));
  });

  it("mixed files: one valid, one invalid → overall fail", async () => {
    fs.readFile
      .mockResolvedValueOnce(`
        <mule>
          <http:request-config/>
          <http:request/>
        </mule>
      `)
      .mockResolvedValueOnce(`
        <mule>
          <http:request streaming="true"/>
        </mule>
      `);

    const result = await HttpStreamingValidator.hasHttpStreamingValidationFailures(["ok.xml", "bad.xml"]);
    expect(result).toBe(true);
    expect(core.error).toHaveBeenCalledWith(
      expect.stringContaining('has streaming="true" but no outputMimeType set')
    );
  });

  it('fails when streaming="true" but outputMimeType is only whitespace', async () => {
    fs.readFile.mockResolvedValue(`
    <mule>
      <http:request streaming="true" outputMimeType="   " />
    </mule>
  `);
    const result = await HttpStreamingValidator.hasHttpStreamingValidationFailures(["d.xml"]);
    expect(result).toBe(true);
    expect(core.error).toHaveBeenCalledWith(
      expect.stringContaining('has streaming="true" but no outputMimeType set')
    );
  });

});
