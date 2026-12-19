<?xml version="1.0" encoding="UTF-8"?>
<schema xmlns="http://purl.oclc.org/dsdl/schematron"
         queryBinding="xslt2">
  <ns prefix="tei" uri="http://www.tei-c.org/ns/1.0"/>

  <pattern id="lemma-rules">
    <!-- every seg claiming to be a lemma must use a documented subtype -->
    <rule context="tei:seg[@type='lemma']">
      <assert test="@subtype = ('inMS', 'added', 'inferred')">
        Lemma must have @subtype inMS, added, or inferred
      </assert>
      <!-- a lemma must not be the last thing in its scholion: commentary must follow -->
      <assert test="following-sibling::node()[normalize-space()]">
        Lemma with no commentary after it
      </assert>
    </rule>
    <!-- no lemma segment outside a textpart/section div -->
    <rule context="tei:seg[@type='lemma'][not(ancestor::tei:div[@type='textpart'])]">
      <report test="true()">
        Lemma found outside a textpart div
      </report>
    </rule>
  </pattern>

  <pattern id="citation-rules">
    <!-- quotation corresp must be a well-formed CTS URN -->
    <rule context="tei:*[@corresp]">
      <assert test="matches(@corresp, '^urn:cts:greekLit:tlg\d+\.tlg\d+')">
        @corresp is not a CTS URN
      </assert>
    </rule>
  </pattern>
</schema>
