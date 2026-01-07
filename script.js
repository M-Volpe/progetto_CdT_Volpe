
$(document).ready(function () {

    // Funzione per mostrare/nascondere i container
    function showContainer(containerToShow, buttonToActivate) {
        // Nascondi tutti i container
        $('#cod, #bibl').addClass('d-none');

        // Rimuovi la classe active da tutti i bottoni e rendili outline-primary
        $('#btn-cod, #btn-bibl').removeClass('btn-primary btn-secondary').addClass('btn-outline-primary');

        // Mostra il container selezionato
        $(containerToShow).removeClass('d-none');

        // Attiva il bottone selezionato (entrambi diventano blu primary)
        $(buttonToActivate).removeClass('btn-outline-primary').addClass('btn-primary');
    }

    // Event handler per il bottone "Descrizione codifica"
    $('#btn-cod').click(function () {
        showContainer('#cod', '#btn-cod');
    });

    // Event handler per il bottone "Descrizione bibliografica"
    $('#btn-bibl').click(function () {
        showContainer('#bibl', '#btn-bibl');
    });

    // Inizializzazione: mostra la descrizione bibliografica per default
    showContainer('#bibl', '#btn-bibl');

    // Funzione generica per gestire i toggle
    function createToggleHandler(buttonId, showClass, hideClass, initialState = false) {
        let isVisible = initialState;

        $(buttonId).click(function () {
            isVisible = !isVisible;

            if (isVisible) {
                if (buttonId === '#reg' || buttonId === '#expan') {
                    // Per reg/expan: mostra/nascondi normalmente
                    $(showClass).removeClass('hidden');
                    if (hideClass) $(hideClass).addClass('hidden');
                } else {
                    // Per entità semantiche: aggiungi solo la classe di stile, non nascondere
                    $(showClass).addClass('active');
                }
                $(this).addClass('active');
            } else {
                if (buttonId === '#reg' || buttonId === '#expan') {
                    // Per reg/expan: nascondi normalmente
                    $(showClass).addClass('hidden');
                    if (hideClass) $(hideClass).removeClass('hidden');
                } else {
                    // Per entità semantiche: rimuovi solo la classe di stile
                    $(showClass).removeClass('active');
                }
                $(this).removeClass('active');
            }
        });

        // Inizializzazione
        if (!initialState) {
            if (buttonId === '#reg' || buttonId === '#expan') {
                // Per reg/expan: nascondi normalmente
                $(showClass).addClass('hidden');
                if (hideClass) $(hideClass).removeClass('hidden');
            } else {
                // Per entità semantiche: rimuovi solo la classe di stile, mantieni visibili
                $(showClass).removeClass('active');
            }
        } else {
            if (buttonId !== '#reg' && buttonId !== '#expan') {
                // Per entità semantiche: aggiungi la classe di stile se inizialmente attivo
                $(showClass).addClass('active');
            }
        }
    }

    // Configurazione dei toggle per ogni bottone
    createToggleHandler('#reg', '.reg', '.orig', false);           // Regolarizzazioni
    createToggleHandler('#expan', '.expan', '.abbr', false);       // Espansioni
    createToggleHandler('#persName', '.persName', null, false);    // Persone 
    createToggleHandler('#placeName', '.placeName', null, false);  // Luoghi 
    createToggleHandler('#orgName', '.orgName', null, false);      // Organizzazioni 
    createToggleHandler('#title', '.title', null, false);          // Opere 
    createToggleHandler('#term', '.term', null, false);            // Termini
    createToggleHandler('#num', '.num', null, false);              // Numeri 
    createToggleHandler('#date', '.date', null, false);            // date
    createToggleHandler('#cit', '.cit', null, false);              // cit 
    createToggleHandler('#ref', '.ref', null, false);              // ref

    $('.zone-link').click(function (e) {
        e.preventDefault(); // Previene il comportamento di default del link

        // Rimuove l'evidenziazione precedente da tutti gli elementi
        $('.paragraph, .text-primary, li').css({
            'border-left': 'none',
            'transition': 'border-left 0.3s ease'
        });

        const targetId = this.getAttribute("href").substring(1); // rimuove il "#"
        const targetElement = document.getElementById(targetId);

        // Se esiste, colora il bordo sinistro e scrolla verso l'elemento
        if (targetElement) {
            $(targetElement).css({
                'border-left': '4px solid rgba(0, 119, 255, 0.8)',
                'transition': 'border-left 0.3s ease'
            });
            
            // Scrolla verso l'elemento
            targetElement.scrollIntoView({ behavior: 'smooth', block: 'center' });
        }
    });
});
