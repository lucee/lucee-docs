<!--
{
  "title": "PDF Engine - CFDOCUMENT using Flying Saucer",
  "id": "pdf-engine-flying-saucer",
  "related": [
    "tag-document"
  ],
  "categories": [
    "pdf"
  ],
  "description": "The new CFDOCUMENT PDF engine, Flying Saucer in Lucee 5.3",
  "menuTitle": "The new PDF engine, Flying Saucer in Lucee 5.3",
  "keywords": [
    "Flying Saucer",
    "PDF Engine",
    "CFDOCUMENT",
    "HTML to PDF",
    "PD4ML",
    "classic",
    "watermark",
    "license"
  ]
}
-->

# PDF Engine - Flying Saucer (CFDocument)

[Flying Saucer](https://github.com/flyingsaucerproject/flyingsaucer) is Lucee's modern PDF engine for HTML to PDF conversion (5.3+).

## Benefits of moving to Flying Saucer from the old engine (PD4ML)

- Full support for CSS 2.1
- On average the generated PDFs are smaller
- Consume less Memory and CPU
- Engine in active development,
- Better Results

## Downsides to Flying Saucer compared to the old engine (PD4ML)

- The generated PDF does not always look exactly the same when generated with the new FC compared to files generated with the PD4ML.

If you need exact PD4ML compatibility, use the classic engine:

**Application.cfc:**

```luceescript
this.pdf.type = "classic";
```

**Application.cfm:**

```lucee
<cfapplication pdf="#\{type:'classic'\}#">
```

**Per-document (PDF Extension 1.0.0.92+):**

```lucee
<cfdocument type="modern">
  or
<cfdocument type="classic">
```

## Font Directory

Specify where your fonts (.ttf, .otf) are located:

```lucee
<cfdocument fontDirectory = "path/to/my/font">
```

**Application.cfc:**

```luceescript
this.pdf.fontDirectory = "path/to/my/font";
```

**Application.cfm:**

```lucee
<cfapplication pdf="#\{fontDirectory	:'path/to/my/font'\}#">
```

Default location: `/WEB_INF/lucee/fonts`

**Note**: Classic engine uses font names from `pd4fonts.properties`. Flying Saucer uses font-family-name from the .ttf file (case-sensitive).

### Simplified Attributes

Instead of verbose attributes:

```lucee
<cfdocument marginTop="5" marginBottom="5" marginLeft="5" marginRight="5" pageWidth="5" pageHeight="5" pageType="A4">
```

Use struct syntax:

```lucee
<cfdocument margin="#\{top:5,bottom:5,left:5,right:5\}#" page="#\{width:5,height:5,type:'A4'\}#">
```

Or even simpler (uniform margin):

```lucee
<cfdocument margin="5" page="#\{width:5,height:5,type:'A4'\}#">
```

### Additional Units

Besides "inch" and "cm", now supports "pixel" and "points":

```lucee
<cfdocument unit="in|cm|px|pt">
```

## PDF Extension Engines and the Classic Engine Watermark

The PDF extension 2.0.x has two engines for `<cfdocument>`:

- **modern** (based on Flying Saucer) is the default.
- **classic** (PD4ML) is opt-in. Select it with `this.pdf.type = "classic";` in `Application.cfc`, or per document with `<cfdocument type="classic">`.

### Watermark with the classic engine (PDF extension 2.0)

Since PDF extension 2.0, the classic engine uses PD4ML v4, which was needed for Jakarta support on Lucee 7. Lucee does not provide a PD4ML license for v4, so the classic engine runs in PD4ML evaluation mode and adds a watermark to the generated PDF.

PDF extension 1.2.x included a licensed older PD4ML version. That version does not work on Lucee 7.

The modern engine is not affected.

**Recommendation:** Use the modern engine. If you run into a specific rendering issue with it, please [report it](https://dev.lucee.org/) so it can be looked at.

### Using your own PD4ML license

From PDF extension 2.0.2.0 ([LDEV-7118](https://luceeserver.atlassian.net/browse/LDEV-7118)), currently available as 2.0.2.0-RC, you can supply your own PD4ML v4 license for the classic engine. The license can be supplied in one of these ways, checked in this order:

1. The JVM system property `lucee.pdf.pd4ml.license`. The value is either the PD4ML activation code or a path or URL to a `pd4ml.lic` file.
2. The environment variable `LUCEE_PDF_PD4ML_LICENSE`. Same values as above; if both are set, the system property wins.
3. A `pd4ml.lic` file in the server context directory (`lucee-server/context`).
4. A `pd4ml.lic` file in the web context directory.

If no license is configured, the classic engine stays in evaluation mode.

Report issues on the [mailing list](https://dev.lucee.org/). See also: [Flying Saucer video](https://www.youtube.com/watch?v=B3Yfa8SUKKg)
