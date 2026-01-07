<?xml version="1.0" encoding="UTF-8"?>

<!--  
   java -jar ".\SaxonHE12-5J\saxon-he-12.5.jar" -s:".\La_Rassegna.xml" -xsl:".\transform.xsl" -o:".\Rassegna.html"
   -->

<xsl:stylesheet
    version="2.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0" 
    xmlns="http://www.w3.org/1999/xhtml">
    
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
    
    <!-- root del file -->
    <xsl:template match="/">

        <!-- html -->
        <html>

            <head>
                <title><xsl:value-of select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title"/></title>
                <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
				<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
				<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous"/>
				<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
                <link rel="stylesheet" type="text/css" href="style.css"/>
                <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
                <script src="script.js"></script>
            </head>

            <body>

                <!-- Sidebar laterale -->
                <nav class="sidebar">
                    <div class="sidebar-content">
                        <button class="sidebar-btn"  id="reg">
                            <span>Regolarizzazioni</span>
                        </button>
                        <button class="sidebar-btn" id="expan">
                            <span>Espansioni</span>
                        </button>
                        <button class="sidebar-btn" id="persName">
                            <span>Persone</span>
                        </button>
                        <button class="sidebar-btn" id="placeName">
                            <span>Luoghi</span>
                        </button>
                        <button class="sidebar-btn" id="orgName">
                            <span>Organizzazioni</span>
                        </button>
                        <button class="sidebar-btn" id="title">
                            <span>Opere</span>
                        </button>
                        <button class="sidebar-btn" id="term">
                            <span>Termini Particolari</span>
                        </button>
                        <button class="sidebar-btn" id="num">
                            <span>Numeri</span>
                        </button>
                        <button class="sidebar-btn" id="date">
                            <span>Date</span>
                        </button>
                        <button class="sidebar-btn" id="cit">
                            <span>cit.</span>
                        </button>
                        <button class="sidebar-btn" id="ref">
                            <span>ref.</span>
                        </button>
                    </div>
                </nav>

                <!-- Contenuto principale -->
                <div class="main-content">

                    <header class="bg-light py-4 border-bottom">

                        <div class="container-fluid">
                            <div class="row align-items-center">
                                <div class="col-2 col-left-no-padding">
                                    <img src="img/logo-unipi.png" alt="Logo unipi" class="img-fluid small-header-logo"/>
                                </div>

                                <div class="col-8 text-center">
                                    <img src="img/logo_rassegna_.jpg" alt="La Rassegna Settimanale Logo" class="img-fluid header-logo"/>
                                </div>

                                <div class="col-2">
                                </div>
                            </div>
                        </div>

                    </header>

                    <div class="heading text-center py-4">

                        <div class="container">
                            <h1 class="mb-3"> <xsl:value-of select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title" /> </h1>
                            <h3 class="mb-2 text-muted"> <xsl:value-of select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:respStmt/tei:resp" /> </h3>
                            <h3 class="mb-0 text-primary"> 
                                <a href="https://github.com/M-Volpe" target="_blank" class="text-decoration-none">
                                    <i class="fab fa-github me-2"></i>
                                    <xsl:value-of select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:respStmt/tei:persName" />
                                </a>
                            </h3>
                            <h5 class="mt-3 text-center text-muted"> 
                                <xsl:apply-templates select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:notesStmt/tei:note" /> 
                            </h5>
                        </div>

                    </div>

                    <div class="articoli_presenti text-center py-4">

                        <div class="container">
                            <h2 class="mb-3"> Contenuto: </h2>

                            <h3 class="mb-4 text-muted">
                                Dal vol. <xsl:value-of select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:sourceDesc/tei:biblStruct[@xml:id='issue_88']/tei:monogr/tei:biblScope[@unit='volume']"/>
                                n. <xsl:value-of select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:sourceDesc/tei:biblStruct[@xml:id='issue_88']/tei:monogr/tei:biblScope[@unit='issue']"/>
                            </h3>
                            <div class="row justify-content-center">
                                <div class="col-md-8">
                                    <ul class="list-group">
                                        <xsl:apply-templates select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:sourceDesc/tei:biblStruct/tei:analytic[@xml:id='Bibl']"/>
                                    </ul>
                                </div>
                            </div>

                            <h3 class="mb-4 text-muted">
                                Dal vol. <xsl:value-of select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:sourceDesc/tei:biblStruct[@xml:id='issue_95']/tei:monogr/tei:biblScope[@unit='volume']"/>
                                n. <xsl:value-of select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:sourceDesc/tei:biblStruct[@xml:id='issue_95']/tei:monogr/tei:biblScope[@unit='issue']"/>
                            </h3>
                            <div class="row justify-content-center">
                                <div class="col-md-8">
                                    <ul class="list-group">
                                        <xsl:apply-templates select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:sourceDesc/tei:biblStruct/tei:analytic[@xml:id='Art_1']"/>
                                        <xsl:apply-templates select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:sourceDesc/tei:biblStruct/tei:analytic[@xml:id='Art_2']"/>
                                        <xsl:apply-templates select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:sourceDesc/tei:biblStruct/tei:analytic[@xml:id='Notizie']"/>
                                    </ul>
                                </div>
                            </div>
                        </div>

                    </div>

                    <div class="info text-center py-5">
                        <div class="container">
                            <h2 class="mb-4"> Info: </h2>
                            
                            <div class="row justify-content-center">
                                <div class="col-md-8">
                                    <div class="d-flex justify-content-center gap-3">
                                        <button class="btn btn-outline-primary" id="btn-cod">
                                            <i class="fas fa-code me-2"></i>
                                            Descrizione codifica
                                        </button>
                                        <button class="btn btn-outline-primary" id="btn-bibl">
                                            <i class="fas fa-book me-2"></i>
                                            Descrizione bibliografica
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="container d-none" id="cod">
                            <div class="containerTabella">
                                <xsl:apply-templates select="tei:TEI/tei:teiHeader/tei:encodingDesc" />
                            </div>
                        </div>

                        <div class="container" id="bibl">
                            <div class="containerTabella">
                                <xsl:apply-templates select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:sourceDesc" />
                            </div>
                        </div>
                    </div>

                    <div class="container">
                        <div class="containerSection">
                            
                            <!-- articoli -->
                            <xsl:for-each select="tei:TEI/tei:text/tei:body/tei:div[@type='journal']/tei:div[@type='article']">
                                <div class="section mb-5">
                                    <div class="card">
                                        <div class="card-header bg-primary text-white text-center py-4">
                                            <h3 class="card-title mb-0">
                                                <xsl:value-of select="tei:head"/>
                                            </h3>
                                        </div>
                                        
                                        <xsl:call-template name="page-column-structure">
                                            <xsl:with-param name="content-node" select="."/>
                                        </xsl:call-template>
                                    </div>
                                </div>
                            </xsl:for-each>
                            
                            <!-- bibliografia -->
                            <xsl:for-each select="tei:TEI/tei:text/tei:body/tei:div[@type='journal']/tei:div[@type='bibliografia_notizie']">
                                <div class="section mb-5">
                                    <div class="card">
                                        <div class="card-header bg-primary text-white text-center py-4">
                                            <h3 class="card-title mb-0">
                                                Bibliografia e notizie
                                            </h3>
                                        </div>
                                        
                                        <xsl:call-template name="page-column-structure">
                                            <xsl:with-param name="content-node" select="."/>
                                        </xsl:call-template>
                                    </div>
                                </div>
                            </xsl:for-each>
                            
                        </div>
                    </div>

                </div> <!-- Fine main-content -->

            </body>

        </html>

    </xsl:template>
    
    <!-- Template per la struttura pagina-colonne -->
    <xsl:template name="page-column-structure">
        <xsl:param name="content-node" select="."/>
        
        <!-- Trova i pb -->
        <xsl:variable name="page-breaks" select="$content-node//tei:pb"/>
        
        <xsl:choose>

            <xsl:when test="$page-breaks">
                <xsl:for-each select="$page-breaks">

                <xsl:variable name="page_id" select="@xml:id"/>
                <xsl:variable name="facs_id" select="substring-after(@facs, '#')"/>

                    <div class="card-body">
                        <div class="page-section text-center mb-4">                                                  
                            <!-- immagine con zone sovrapposte -->
                            <div class="facsimile-container text-center mb-4" id="{$facs_id}">
                                <img src="img/{$facs_id}.png" alt="Pagina {$facs_id}" class="img-fluid border shadow-sm" id="pagine"/>
                                <!-- Zone sovrapposte all'immagine -->
                                <div class="zones-overlay">
                                    <xsl:apply-templates select="/tei:TEI/tei:facsimile/tei:surface[@xml:id = $facs_id]/tei:zone"/>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Contenuto della pagina diviso in colonne corrispondenti al facsimile -->
                    <div class="page-content">
                        <div class="row">

                            <div class="col-md-6">
                                <div class="column-content p-3 border-end">
                                    <h6 class="text-muted text-center mb-3">Colonna 1</h6>
                                    <xsl:apply-templates select="$content-node//tei:*[@corresp = concat('#', $content-node//tei:cb[@corresp = concat('#', $page_id) and @n = '1']/@xml:id)]"/>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="column-content p-3">
                                    <h6 class="text-muted text-center mb-3">Colonna 2</h6>
                                    <xsl:apply-templates select="$content-node//tei:*[@corresp = concat('#', $content-node//tei:cb[@corresp = concat('#', $page_id) and @n = '2']/@xml:id)]"/>
                                </div>
                            </div>
                        </div>
                    </div>

                </xsl:for-each>
            </xsl:when>

        </xsl:choose>

    </xsl:template>

    <!-- Template per gestire i tei:analytic -->
    <xsl:template match="tei:analytic">
        <xsl:variable name="articleId" select="@xml:id"/>
        <xsl:variable name="pages" select="../tei:monogr/tei:biblScope[@unit='page' and @corresp=$articleId]"/>
        
            <li class="list-group-item d-flex justify-content-between align-items-start">
                <div class="ms-2 me-auto">
                    <div class="fw-bold text-start">
                        <xsl:value-of select="tei:title[@level='a']"/>
                    </div>
                </div>
                    <xsl:if test="$pages and normalize-space($pages) != ''">
                        <!-- serve solo la prima pagina per il collegamento con il corrispettivo facsimile -->
                        <xsl:variable name="pageText" select="string($pages)"/> <xsl:variable name="firstPage">
                            <xsl:choose>
                            <!-- distinzione tra pagina singola o insieme di pagine -->
                                <xsl:when test="contains($pageText, '-')">
                                    <xsl:value-of select="normalize-space(substring-before($pageText, '-'))"/>
                                </xsl:when>
                                <xsl:when test="contains($pageText, '–')"> <xsl:value-of select="normalize-space(substring-before($pageText, '–'))"/>
                                </xsl:when>
                                <xsl:otherwise>
                                    <xsl:value-of select="normalize-space($pageText)"/>
                                </xsl:otherwise>
                            </xsl:choose>
                        </xsl:variable>

                        <a class="linkInterno">
                            <xsl:attribute name="href">#p<xsl:value-of select="$firstPage"/></xsl:attribute>
                            <span class="badge bg-primary rounded-pill">
                                Pag. <xsl:value-of select="$pageText"/>
                            </span>
                        </a>
                    </xsl:if>
            </li>
    </xsl:template>

    <!-- Template per gestire l'encodingDesc (descrizione della codifica) -->
    <xsl:template match="tei:encodingDesc">
        <div class="row justify-content-center mt-4">
            <div class="col-md-10">
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h4 class="card-title mb-0">
                            <i class="fas fa-code me-2"></i>
                            Descrizione della Codifica
                        </h4>
                    </div>
                    <div class="card-body">
                        
                        <!-- Descrizione del progetto -->

                            <div class="mb-4">
                                <h5 class="text-primary mb-3">
                                    <i class="fas fa-project-diagram me-2"></i>
                                    Progetto
                                </h5>
                                <div class="border-start border-primary border-3 ps-3">
                                    <xsl:apply-templates select="tei:projectDesc/tei:p"/>
                                </div>
                            </div>

                        <!-- Campionamento -->

                            <div class="mb-4">
                                <h5 class="text-success mb-3">
                                    <i class="fas fa-sample me-2"></i>
                                    Selezione del Campione
                                </h5>
                                <div class="border-start border-success border-3 ps-3">
                                    <xsl:apply-templates select="tei:samplingDecl/tei:p"/>
                                </div>
                            </div>

                        <!-- Dichiarazioni editoriali -->

                            <div class="mb-3">
                                <h5 class="text-warning mb-3">
                                    <i class="fas fa-edit me-2"></i>
                                    Criteri Editoriali
                                </h5>
                                <div class="border-start border-warning border-3 ps-3">
                                    <xsl:apply-templates select="tei:editorialDecl/tei:normalization/tei:p"/>
                                </div>
                            </div>
                    </div>
                </div>
            </div>
        </div>
    </xsl:template>

    <!-- Template per gestire gli elementi gi -->
    <xsl:template match="tei:gi">
        <code class="bg-light text-dark px-1 rounded">&lt;<xsl:apply-templates/>&gt;</code>
    </xsl:template>

    <!-- Template per gestire le liste ul -->
    <xsl:template match="tei:list">
        <ul class="list-unstyled ps-3">
            <xsl:apply-templates/>
        </ul>
    </xsl:template>

    <!-- Template per gestire gli elementi li -->
    <xsl:template match="tei:item">
        <li class="mb-1">
            <xsl:if test="@xml:id"> <!-- gestione per le notizie -->
                <xsl:attribute name="id">
                    <xsl:value-of select="@xml:id"/>
                </xsl:attribute>
            </xsl:if>
            <i class="fas fa-chevron-right text-primary me-2"></i>
            <xsl:apply-templates/>
        </li>
    </xsl:template>

    <!-- Template per gestire le informazioni bibliografiche -->
    <xsl:template match="tei:sourceDesc">
        <div class="row justify-content-center mt-4">
            <div class="col-md-10">
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h4 class="card-title mb-0">
                            <i class="fas fa-book me-2"></i>
                            Descrizione Bibliografica
                        </h4>
                    </div>
                    <div class="card-body">
                        
                        <!-- Titolo della rivista -->
                        <div class="mb-4">
                            <h5 class="text-primary mb-3">
                                <i class="fas fa-newspaper me-2"></i>
                                Titolo
                            </h5>
                            <div class="border-start border-primary border-3 ps-3">
                                <p><xsl:value-of select="tei:biblStruct[1]/tei:monogr/tei:title[@level='j']"/></p>
                            </div>
                        </div>

                        <!-- Fondatori -->
                            <div class="mb-4">
                                <h5 class="text-success mb-3">
                                    <i class="fas fa-users me-2"></i>
                                    Fondata da
                                </h5>
                                <div class="border-start border-success border-3 ps-3">
                                    <p>
                                        <xsl:for-each select="tei:biblStruct[1]/tei:monogr/tei:respStmt/tei:name"> <!-- itera sui nomi dentro un singolo biblStruct-->
                                            <xsl:value-of select="."/>
                                            <xsl:if test="position() != last()">, </xsl:if>
                                        </xsl:for-each>
                                    </p>
                                </div>
                            </div>

                        <!-- Informazioni di stampa -->
                            <div class="mb-3">
                                <h5 class="text-warning mb-3">
                                    <i class="fas fa-print me-2"></i>
                                    Stampa
                                </h5>
                                <div class="border-start border-warning border-3 ps-3">
                                    <p><strong>Luogo: </strong> <xsl:value-of select="tei:biblStruct[1]/tei:monogr/tei:imprint/tei:pubPlace"/></p>
                                    <p><strong>Editore: </strong> <xsl:value-of select="tei:biblStruct[1]/tei:monogr/tei:imprint/tei:publisher"/></p>
                                    <p><strong>Date: </strong>
                                        <xsl:for-each select="tei:biblStruct/tei:monogr/tei:imprint/tei:date"> <!-- itera sulle date dentro i due biblStruct-->
                                            <xsl:value-of select="."/>
                                            <xsl:if test="position() != last()">, </xsl:if>
                                        </xsl:for-each>
                                    </p>
                                </div>
                            </div>

                    </div>
                </div>
            </div>
        </div>
    </xsl:template>

    <!-- Template per gestire i paragrafi (ab) -->
    <xsl:template match="tei:ab">
        <div class="paragraph mb-3">
            <xsl:if test="@xml:id">
                <xsl:attribute name="id">
                    <xsl:value-of select="@xml:id"/>
                </xsl:attribute>
            </xsl:if>
            <xsl:apply-templates/>
        </div>
    </xsl:template>

    <!-- Template per gestire i line break (lb) -->
    <xsl:template match="tei:lb">
        <br/>
    </xsl:template>

    <!-- Template per gestire @rend su qualsiasi elemento -->
    <xsl:template match="tei:*[@rend='italic']">
        <xsl:element name="span">
            <xsl:attribute name="class">italic</xsl:attribute>
            <xsl:next-match/> <!-- applico il template dopo aver applicato i template appositi per i tag semantici per evitare conflitti nei tag html -->
        </xsl:element>
    </xsl:template>

    <!-- Template per gestire gli head -->
    <xsl:template match="tei:head">
        <h5 class="text-primary fw-bold mb-1 text-center">
            <xsl:if test="@xml:id">
                <xsl:attribute name="id">
                    <xsl:value-of select="@xml:id"/>
                </xsl:attribute>
            </xsl:if>
            <xsl:apply-templates/>
        </h5>
    </xsl:template>

    <!-- Template regolarizzazioni -->
    <xsl:template match="tei:reg">
        <xsl:element name="span">
            <xsl:attribute name="class">reg</xsl:attribute>
            <xsl:apply-templates />
        </xsl:element>
    </xsl:template>

    <xsl:template match="tei:orig">
        <xsl:element name="span">
            <xsl:attribute name="class">orig</xsl:attribute>
            <xsl:apply-templates />
        </xsl:element>
    </xsl:template>


    <!-- Template abbreviazioni -->
    <xsl:template match="tei:expan">
        <xsl:element name="span">
            <xsl:attribute name="class">expan</xsl:attribute>
            <xsl:apply-templates />
        </xsl:element>
    </xsl:template>

    <xsl:template match="tei:abbr">
        <xsl:element name="span">
            <xsl:attribute name="class">abbr</xsl:attribute>
            <xsl:apply-templates />
        </xsl:element>
    </xsl:template>

    <!-- Template Persone -->
    <xsl:template match="tei:persName">

        <xsl:variable name="ref_id" select="substring-after(@ref, '#')"/>
        <xsl:variable name="person" select="/tei:TEI/tei:text/tei:back/tei:div/tei:listPerson/tei:person[@xml:id = $ref_id]"/>
        <xsl:variable name="link" select="$person/tei:persName/tei:ref/@target"/>

        <xsl:choose> <!-- distinzione casi in base alla presenza del link -->
            <xsl:when test="$link">
                <a href="{$link}" target="_blank" class="pers-link">
                    <span class="persName">
                        <xsl:apply-templates/> 
                        <span class="dati">
                             <!-- ogni dato viene mostrato solo se non è vuoto -->
                            <xsl:if test="normalize-space(string($person/tei:persName[1])) != ''">
                                <strong>Nome: </strong><xsl:value-of select="$person/tei:persName[1]"/><br/>
                            </xsl:if>
                            <xsl:if test="normalize-space(string($person/tei:birth[1])) != ''">
                                <strong>Nascita: </strong><xsl:value-of select="$person/tei:birth[1]"/><br/>
                            </xsl:if>
                            <xsl:if test="normalize-space(string($person/tei:death[1])) != ''">
                                <strong>Morte: </strong><xsl:value-of select="$person/tei:death[1]"/><br/>
                            </xsl:if>
                            <xsl:if test="normalize-space(string($person/tei:occupation[1])) != ''">
                                <strong>Professione: </strong><xsl:value-of select="$person/tei:occupation[1]"/><br/>
                            </xsl:if>
                            <xsl:if test="normalize-space(string($person/tei:note[1])) != ''">
                                <strong>Note: </strong><xsl:value-of select="$person/tei:note[1]"/><br/>
                            </xsl:if>
                        </span>
                    </span>
                </a>
            </xsl:when>


            <xsl:otherwise>
                <span class="persName">
                    <xsl:apply-templates/>
                    <span class="dati">
                        <!-- ogni dato viene mostrato solo se non è vuoto -->
                        <xsl:if test="normalize-space(string($person/tei:persName[1])) != ''">
                            <strong>Nome: </strong><xsl:value-of select="$person/tei:persName[1]"/><br/>
                        </xsl:if>
                        <xsl:if test="normalize-space(string($person/tei:birth[1])) != ''">
                            <strong>Nascita: </strong><xsl:value-of select="$person/tei:birth[1]"/><br/>
                        </xsl:if>
                        <xsl:if test="normalize-space(string($person/tei:death[1])) != ''">
                            <strong>Morte: </strong><xsl:value-of select="$person/tei:death[1]"/><br/>
                        </xsl:if>
                        <xsl:if test="normalize-space(string($person/tei:occupation[1])) != ''">
                            <strong>Professione: </strong><xsl:value-of select="$person/tei:occupation[1]"/><br/>
                        </xsl:if>
                        <xsl:if test="normalize-space(string($person/tei:note[1])) != ''">
                            <strong>Note: </strong><xsl:value-of select="$person/tei:note[1]"/><br/>
                        </xsl:if>
                    </span>
                </span>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <!-- Template luoghi -->
    <xsl:template match="tei:placeName">

        <xsl:variable name="ref_id" select="substring-after(@ref, '#')"/>
        <xsl:variable name="place" select="/tei:TEI/tei:text/tei:back/tei:div/tei:listPlace/tei:place[@xml:id = $ref_id]"/>
        <xsl:variable name="link" select="$place/tei:placeName/tei:ref/@target"/>

        <xsl:choose> <!-- distinzione casi in base alla presenza del link -->
            <xsl:when test="$link">
                <a href="{$link}" target="_blank" class="place-link">
                    <span class="placeName">
                        <xsl:apply-templates/>
                        <span class="dati">
                            <strong>Nome: </strong><xsl:value-of select="$place/tei:placeName"/><br/>
                            <strong>Località: </strong>
                            <!-- prende sia country che bloc e li separa con , -->
                            <xsl:for-each select="$place/tei:location/*">
                                <xsl:value-of select="."/>
                                <xsl:if test="position() != last()">, </xsl:if>
                            </xsl:for-each>
                        </span>
                    </span>
                </a>
            </xsl:when>

            <xsl:otherwise>
                <span class="placeName">
                    <xsl:apply-templates/>
                    <span class="dati">
                        <strong>Nome: </strong><xsl:value-of select="$place/tei:placeName"/><br/>
                        <xsl:for-each select="$place/tei:location/*">
                            <xsl:value-of select="."/>
                            <xsl:if test="position() != last()">, </xsl:if>
                        </xsl:for-each>
                    </span>
                </span>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <!-- Template organizzazioni -->
    <xsl:template match="tei:orgName">

        <xsl:variable name="ref_id" select="substring-after(@ref, '#')"/>
        <xsl:variable name="org" select="/tei:TEI/tei:text/tei:back/tei:div/tei:listOrg/tei:org[@xml:id = $ref_id]"/>
        <xsl:variable name="link" select="$org/tei:orgName/tei:ref/@target"/>

        <xsl:choose> <!-- distinzione casi in base alla presenza del link -->
            <xsl:when test="$link">
                <a href="{$link}" target="_blank" class="org-link">
                    <span class="orgName">
                        <xsl:apply-templates/>
                        <span class="dati">
                            <!-- ogni dato viene mostrato solo se non è vuoto -->
                            <xsl:if test="normalize-space(string($org/tei:orgName[1])) != ''">
                                <strong>Nome: </strong><xsl:value-of select="$org/tei:orgName[1]"/><br/>
                            </xsl:if>
                            <xsl:if test="normalize-space(string($org/tei:location[1])) != ''">
                                <strong>Luogo: </strong><xsl:value-of select="$org/tei:location[1]"/><br/>
                            </xsl:if>
                            <xsl:if test="normalize-space(string($org/tei:desc[1])) != ''">
                                <strong>Descrizione: </strong><xsl:value-of select="$org/tei:desc[1]"/><br/>
                            </xsl:if>
                        </span>
                    </span>
                </a>
            </xsl:when>

            <xsl:otherwise>
                <span class="orgName">
                    <xsl:apply-templates/>
                    <span class="dati">
                        <!-- ogni dato viene mostrato solo se non è vuoto -->
                        <xsl:if test="normalize-space(string($org/tei:orgName[1])) != ''">
                            <strong>Nome: </strong><xsl:value-of select="$org/tei:orgName[1]"/><br/>
                        </xsl:if>
                        <xsl:if test="normalize-space(string($org/tei:location[1])) != ''">
                            <strong>Luogo: </strong><xsl:value-of select="$org/tei:location[1]"/><br/>
                        </xsl:if>
                        <xsl:if test="normalize-space(string($org/tei:desc[1])) != ''">
                            <strong>Descrizione: </strong><xsl:value-of select="$org/tei:desc[1]"/><br/>
                        </xsl:if>
                    </span>
                </span>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <!-- Template Opere -->
    <xsl:template match="tei:title">

        <xsl:variable name="ref_id" select="substring-after(@ref, '#')"/>
        <xsl:variable name="bibl"
            select="/tei:TEI/tei:text/tei:back/tei:div/tei:listBibl/tei:bibl[@xml:id = $ref_id]"/>
        <xsl:variable name="link" select="$bibl/tei:ref/@target"/>

        <xsl:choose> <!-- distinzione casi in base alla presenza del link -->
            <xsl:when test="$link">
                <a href="{$link}" target="_blank" class="title-link">
                    <span class="title">
                        <xsl:apply-templates/>
                        <span class="dati">
                             <!-- ogni dato viene mostrato solo se non è vuoto -->
                            <xsl:if test="normalize-space(string($bibl/tei:title[1])) != ''">
                                <strong>Titolo: </strong><xsl:value-of select="$bibl/tei:title[1]"/><br/>
                            </xsl:if>
                            <xsl:if test="normalize-space(string($bibl/tei:date[1])) != ''">
                                <strong>Data: </strong><xsl:value-of select="$bibl/tei:date[1]"/><br/>
                            </xsl:if>
                            <xsl:if test="normalize-space(string($bibl/tei:author[1])) != ''">
                                <strong>Autore: </strong><xsl:value-of select="$bibl/tei:author[1]"/><br/>
                            </xsl:if>
                            <xsl:if test="normalize-space(string($bibl/tei:editor[1])) != ''">
                                <strong>curatore: </strong><xsl:value-of select="$bibl/tei:editor[1]"/><br/>
                            </xsl:if>
                            <xsl:if test="normalize-space(string($bibl/tei:publisher[1])) != ''">
                                <strong>editore: </strong><xsl:value-of select="$bibl/tei:publisher[1]"/><br/>
                            </xsl:if>
                            <xsl:if test="normalize-space(string($bibl/tei:pubPlace[1])) != ''">
                                <strong>luogo di pubblicazione: </strong><xsl:value-of select="$bibl/tei:pubPlace[1]"/><br/>
                            </xsl:if>
                        </span>
                    </span>
                </a>
            </xsl:when>

            <xsl:otherwise>
                <span class="title">
                    <xsl:apply-templates/>
                    <span class="dati">
                        <xsl:if test="normalize-space(string($bibl/tei:title[1])) != ''">
                            <strong>Titolo: </strong><xsl:value-of select="$bibl/tei:title[1]"/><br/>
                        </xsl:if>
                        <xsl:if test="normalize-space(string($bibl/tei:date[1])) != ''">
                            <strong>Data: </strong><xsl:value-of select="$bibl/tei:date[1]"/><br/>
                        </xsl:if>
                        <xsl:if test="normalize-space(string($bibl/tei:author[1])) != ''">
                            <strong>Autore: </strong><xsl:value-of select="$bibl/tei:author[1]"/><br/>
                        </xsl:if>
                        <xsl:if test="normalize-space(string($bibl/tei:editor[1])) != ''">
                            <strong>curatore: </strong><xsl:value-of select="$bibl/tei:editor[1]"/><br/>
                        </xsl:if>
                        <xsl:if test="normalize-space(string($bibl/tei:publisher[1])) != ''">
                            <strong>editore: </strong><xsl:value-of select="$bibl/tei:publisher[1]"/><br/>
                        </xsl:if>
                        <xsl:if test="normalize-space(string($bibl/tei:pubPlace[1])) != ''">
                            <strong>luogo di pubblicazione: </strong><xsl:value-of select="$bibl/tei:pubPlace[1]"/><br/>
                        </xsl:if>
                    </span>
                </span>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <!-- Template Termini particolari -->
    <xsl:template match="tei:term">
        <xsl:element name="span">
            <xsl:attribute name="class">term</xsl:attribute>
                <xsl:variable name="ref_id" select="substring-after(@ref, '#')"/>
                <xsl:variable name="item" select="/tei:TEI/tei:text/tei:back/tei:div/tei:list/tei:item[@xml:id = $ref_id]"/>
                <span class="dati">
                    <strong>Descrizione: </strong><xsl:value-of select="$item/tei:desc"/><br/>
                </span>
            <xsl:apply-templates/>
        </xsl:element>
    </xsl:template>

    <!-- Template numeri -->
    <xsl:template match="tei:num">
        <xsl:element name="span">
            <xsl:attribute name="class">num</xsl:attribute>
                <xsl:variable name="value" select="@value"/>
                <span class="dati">
                    <strong>valore: </strong><xsl:value-of select="$value"/><br/>
                </span>
            <xsl:apply-templates/>
        </xsl:element>
    </xsl:template>

    <!-- Template date -->
    <xsl:template match="tei:date">
        <xsl:element name="span">
            <xsl:attribute name="class">date</xsl:attribute>
                <xsl:variable name="value" select="@when"/>
                <span class="dati">
                    <strong>data: </strong><xsl:value-of select="$value"/><br/>
                </span>
            <xsl:apply-templates/>
        </xsl:element>
    </xsl:template>

    <!-- Template citazioni / esempi -->
    <xsl:template match="tei:q">
        <xsl:element name="span">
            <xsl:attribute name="class">cit</xsl:attribute>
                <xsl:variable name="ref_id" select="substring-after(@who, '#')"/>
                <xsl:variable name="person" select="/tei:TEI/tei:text/tei:back/tei:div/tei:listPerson/tei:person[@xml:id = $ref_id]"/>
                <span class="dati">
                    <strong>chi: </strong><xsl:value-of select="$person/tei:persName"/><br/>
                </span>
            <xsl:apply-templates/>
        </xsl:element>
    </xsl:template>

        <!-- Template riferimenti -->
    <xsl:template match="tei:body//tei:ref">
        <xsl:element name="span">
            <xsl:attribute name="class">ref</xsl:attribute>
                <xsl:variable name="ref_id" select="substring-after(@target, '#')"/>
                <xsl:variable name="bibl" select="/tei:TEI/tei:text/tei:back/tei:div/tei:listBibl/tei:bibl[@xml:id = $ref_id]"/>
                <xsl:if test="$bibl">
                    <span class="dati">
                        <strong>opera: </strong><xsl:value-of select="$bibl/tei:title"/><br/>
                    </span>
                </xsl:if>
            <xsl:apply-templates/>
        </xsl:element>
    </xsl:template>

    <xsl:template match="tei:teiHeader//tei:ref">
        <xsl:choose>
            <xsl:when test="@target">
                <a href="{@target}" target="_blank">
                    <xsl:apply-templates/>
                </a>
            </xsl:when>
            <xsl:otherwise>
                <xsl:apply-templates/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>


    <xsl:template match="tei:zone">
        <!-- salva l'id della zona -->
        <xsl:variable name="zone_id" select="@xml:id"/>
        
        <!-- Cerca gli elementi ab o head o item che hanno facs uguale a #zone_id -->
        <xsl:variable name="target_element" select="//tei:ab[@facs = concat('#', $zone_id)] | //tei:head[@facs = concat('#', $zone_id)] | //tei:item[@facs = concat('#', $zone_id)]"/>
        
        <!-- dimensioni immagine, risale a graphic e estrae solo il numero di width e height -->
        <xsl:variable name="width_text" select="string(../tei:graphic/@width)"/>
        <xsl:variable name="height_text" select="string(../tei:graphic/@height)"/>

        <!-- conversione da stringa  a numero per effettuare i calcoli -->
        <xsl:variable name="img_width" select="number(substring-before($width_text, 'px'))"/>
        <xsl:variable name="img_height" select="number(substring-before($height_text, 'px'))"/>
        
        <a class="zone-link">
            <xsl:attribute name="href">#<xsl:value-of select="$target_element/@xml:id"/></xsl:attribute>
            <div class="zone">
                <xsl:attribute name="style">
                    <xsl:value-of select="concat(
                        'left:', format-number(@ulx div $img_width * 100, '0.##'), '%;',
                        'top:', format-number((@uly div $img_height * 100 - 1), '0.##'), '%;',
                        'width:', format-number((@lrx - @ulx) div $img_width * 100, '0.##'), '%;',
                        'height:', format-number((@lry - @uly) div $img_height * 100, '0.##'), '%;'
                    )"/>
                </xsl:attribute>
            </div>
        </a>

    </xsl:template>


</xsl:stylesheet>