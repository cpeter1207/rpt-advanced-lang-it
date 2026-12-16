no-links =
    .text = NESSUN COLLEGAMENTO
    .tts = Nessun collegamento
    .morse = NESSUN COLLEGAMENTO

incoming-text =
    .text = { $source } dice: { $body }
    .tts = { $kind ->
        [node] Il nodo { $source } dice: { $body }
       *[callsign] { $source } dice: { $body }
        }
    .morse = { $source } DICE { $body }

peer-connected-local =
    .text = { $peer } collegato
    .tts = { $peer } collegato
    .morse = { $peer } COLLEGATO

peer-disconnected-local =
    .text = { $peer } scollegato
    .tts = { $peer } scollegato
    .morse = { $peer } SCOLLEGATO

link-status =
    .text = { $count ->
        [1] LINK { $peer } { $mode ->
            [transceive] RICEZIONE TRASMISSIONE
            [monitor] SOLO ASCOLTO
           *[local] LOCALE
        }
       *[other] { $count } LINK { $peer } { $mode ->
            [transceive] RICEZIONE TRASMISSIONE
            [monitor] SOLO ASCOLTO
           *[local] LOCALE
        }
    }
    .tts = { $count ->
        [1] Collegamento a { $peer }, { $mode ->
            [transceive] ricezione e trasmissione
            [monitor] solo ascolto
           *[local] locale
        }
       *[other] { $count } collegamenti. { $peer }, { $mode ->
            [transceive] ricezione e trasmissione
            [monitor] solo ascolto
           *[local] locale
        }
    }
    .morse = { $count ->
        [1] LINK { $peer } { $mode ->
            [transceive] RICEZIONE TRASMISSIONE
            [monitor] SOLO ASCOLTO
           *[local] LOCALE
        }
       *[other] { $count } LINK { $peer } { $mode ->
            [transceive] RICEZIONE TRASMISSIONE
            [monitor] SOLO ASCOLTO
           *[local] LOCALE
        }
    }

last-keyed-none =
    .text = NESSUNA TRASMISSIONE
    .tts = Nessuna stazione ha ancora trasmesso
    .morse = NESSUNA TRASMISSIONE

last-keyed =
    .text = ULTIMO TX { $peer }
    .tts = Ultimo nodo in trasmissione: { $peer }
    .morse = ULTIMO TX { $peer }

peer-connected-third-party =
    .text = { $first } COLLEGATO A { $second }
    .tts = { $first } collegato a { $second }
    .morse = { $first } COLLEGATO A { $second }

peer-disconnected-third-party =
    .text = { $first } SCOLLEGATO DA { $second }
    .tts = { $first } scollegato da { $second }
    .morse = { $first } SCOLLEGATO DA { $second }

day-of-week =
    .text = { $day ->
        [sunday] Domenica
        [monday] Lunedì
        [tuesday] Martedì
        [wednesday] Mercoledì
        [thursday] Giovedì
        [friday] Venerdì
        *[saturday] Sabato
    }
    .tts = { $day ->
        [sunday] Domenica
        [monday] Lunedì
        [tuesday] Martedì
        [wednesday] Mercoledì
        [thursday] Giovedì
        [friday] Venerdì
        *[saturday] Sabato
    }
    .morse = { $day ->
        [sunday] DOMENICA
        [monday] LUNEDI
        [tuesday] MARTEDI
        [wednesday] MERCOLEDI
        [thursday] GIOVEDI
        [friday] VENERDI
        *[saturday] SABATO
    }

greeting-morning =
    .text = Buongiorno
    .tts = Buongiorno
    .morse = BUONGIORNO

greeting-afternoon =
    .text = Buon pomeriggio
    .tts = Buon pomeriggio
    .morse = BUON POMERIGGIO

greeting-evening =
    .text = Buonasera
    .tts = Buonasera
    .morse = BUONASERA

time-announcement =
    .text = { $greeting_text }. Ora: { $time }.
    .tts = { $greeting_tts }. Ora: { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $hour ->
        [dodici] { $period ->
            [am] mezzanotte
           *[pm] mezzogiorno
        }
        [uno] l'una
       *[other] le{ $join }{ $hour }
    }{ $join }{ $exact_hour ->
        [yes] in{ $join }punto
       *[no] e{ $join }{ $minute }{ $include_seconds ->
            [yes] { $join }e{ $join }{ $second_number ->
                [1] un{ $join }secondo
               *[other] { $second }{ $join }secondi
            }
           *[no] { "" }
        }
    }{ $hour ->
        [dodici] { "" }
       *[other] { $join }{ $period ->
            [am] di mattina
           *[pm] { $hour ->
                [uno] del pomeriggio
                [due] del pomeriggio
                [tre] del pomeriggio
                [quattro] del pomeriggio
                [cinque] del pomeriggio
               *[other] di sera
            }
        }
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = Ore{ $join }{ $hour }{ $join }{ $exact_hour ->
        [yes] in{ $join }punto
       *[no] e{ $join }{ $minute }{ $include_seconds ->
            [yes] { $join }e{ $join }{ $second_number ->
                [1] un{ $join }secondo
               *[other] { $second }{ $join }secondi
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = zero{ $join }{ $number ->
        [0] zero
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] zero
        [1] uno
        [2] due
        [3] tre
        [4] quattro
        [5] cinque
        [6] sei
        [7] sette
        [8] otto
        [9] nove
        [10] dieci
        [11] undici
        [12] dodici
        [13] tredici
        [14] quattordici
        [15] quindici
        [16] sedici
        [17] diciassette
        [18] diciotto
        [19] diciannove
        [20] venti
        [21] ventuno
        [22] ventidue
        [23] ventitré
        [24] ventiquattro
        [25] venticinque
        [26] ventisei
        [27] ventisette
        [28] ventotto
        [29] ventinove
        [30] trenta
        [31] trentuno
        [32] trentadue
        [33] trentatré
        [34] trentaquattro
        [35] trentacinque
        [36] trentasei
        [37] trentasette
        [38] trentotto
        [39] trentanove
        [40] quaranta
        [41] quarantuno
        [42] quarantadue
        [43] quarantatré
        [44] quarantaquattro
        [45] quarantacinque
        [46] quarantasei
        [47] quarantasette
        [48] quarantotto
        [49] quarantanove
        [50] cinquanta
        [51] cinquantuno
        [52] cinquantadue
        [53] cinquantatré
        [54] cinquantaquattro
        [55] cinquantacinque
        [56] cinquantasei
        [57] cinquantasette
        [58] cinquantotto
        [59] cinquantanove
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = Nodo,{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Ora: { $time }.
    .morse = { $time }

site-temperature =
    .text = Temperatura: { $temperature }
    .tts = La temperatura è { $temperature }.
    .morse = TEMP { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label } non disponibile
    .tts = { $label } non disponibile.
    .morse = { $label } NON DISP

site-query-unavailable =
    .text = Misura richiesta non disponibile
    .tts = La misura richiesta non è disponibile.
    .morse = MISURA NON DISP

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label }: { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label } attivo
    .tts = { $label } attivo.
    .morse = { $label } ATTIVO

site-input-inactive =
    .text = { $label } inattivo
    .tts = { $label } inattivo.
    .morse = { $label } INATTIVO

site-unit-volts =
    .text = volt
    .tts = volt
    .morse = V

site-unit-amps =
    .text = ampere
    .tts = ampere
    .morse = A

site-unit-celsius =
    .text = gradi Celsius
    .tts = gradi Celsius
    .morse = C

site-unit-watts =
    .text = watt
    .tts = watt
    .morse = W

site-unit-joules =
    .text = joule
    .tts = joule
    .morse = J

site-unit-rpm =
    .text = giri/min
    .tts = giri al minuto
    .morse = giri/min

site-unit-percent =
    .text = per cento
    .tts = per cento
    .morse = PERCENTO

loop-rejected =
    .text = Collegamento al nodo { $node } rifiutato: creerebbe un anello
    .tts = Collegamento a { $node } rifiutato per evitare un anello.
    .morse = LINK A { $node } RIFIUTATO ANELLO

remote-command-unsupported =
    .text = Il nodo { $node } non supporta i comandi remoti
    .tts = { $node } non supporta i comandi remoti.
    .morse = Il nodo { $node } non supporta i comandi remoti

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] nodo { $node } { $callsign }
       *[node] nodo { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] nodo { $node } { $callsign }
       *[node] nodo { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] NODO { $node } { $callsign }
       *[node] NODO { $node }
    }

priority-group-selected =
    .text = { $group }: nodo { $peer } collegato
    .tts = { $group }. { $peer } collegato.
    .morse = { $group } NODO { $peer } COLLEGATO

priority-group-unavailable =
    .text = { $group } NON DISP
    .tts = { $group } non disponibile.
    .morse = { $group } NON DISP

scheduled-link-change =
    .text = { $direction ->
        [connect] Collegamento a { $target } tra { $time_remaining }
       *[disconnect] Scollegamento da { $target } tra { $time_remaining }
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] LINK A { $target } TRA { $time_remaining }
       *[disconnect] SGANCIO DA { $target } TRA { $time_remaining }
        }

repeater-timed-out =
    .text = Tempo limite di trasmissione del ponte ripetitore raggiunto dopo { $duration }.
    .tts = Tempo limite di trasmissione del ponte ripetitore raggiunto dopo { $duration }.
    .morse = TEMPO TX SCADUTO DOPO { $duration }

repeater-timeout-cleared =
    .text = Limite di trasmissione del ponte ripetitore ripristinato.
    .tts = Limite di trasmissione del ponte ripetitore ripristinato.
    .morse = LIMITE TX RIPRISTINATO

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } mese
           *[other] { $count } mesi
            }
        [week] { $count ->
            [one] { $count } settimana
           *[other] { $count } settimane
            }
        [day] { $count ->
            [one] { $count } giorno
           *[other] { $count } giorni
            }
        [hour] { $count ->
            [one] { $count } ora
           *[other] { $count } ore
            }
        [minute] { $count ->
            [one] { $count } minuto
           *[other] { $count } minuti
            }
       *[second] { $count ->
            [one] { $count } secondo
           *[other] { $count } secondi
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] MES
        [week] SETT
        [day] G
        [hour] H
        [minute] MIN
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head } e { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Picco { $peak_dbfs } dBFS. Valore efficace { $rms_dbfs } dBFS.
    .tts = Picco { $peak_dbfs } dBFS. Valore efficace { $rms_dbfs } dBFS.
    .morse = PICCO { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = nessuna cifra
    .tts = nessuna cifra
    .morse = NESSUNA CIFRA
pad-test-overflow =
    .text = troppe cifre
    .tts = troppe cifre
    .morse = TROPPE CIFRE
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] asterisco
        [pound] cancelletto
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] ASTERISCO
        [pound] CANCELLETTO
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Comando radio remoto eseguito.
    .morse = REMOTO OK
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] La radio remota è occupata. Riprovare.
        [stopped] La radio remota non è disponibile.
        [stale_source] Comando radio remoto annullato.
       *[rejected] Comando radio remoto non riuscito. Errore { $code }.
        }
    .morse = REMOTO { $reason ->
        [busy] OCC
        [stopped] STOP
        [stale_source] ANN
       *[rejected] ERR { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] hertz
        [2] milliwatt
        [3] D C S
        [4] decibel
        [5] parole al minuto
        [6] rapporto
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] WPM
        [6] RAPP
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Frequenza di ricezione
        [2] Frequenza di trasmissione
        [3] Modo
        [4] Larghezza di banda passante
        [5] V F O di ricezione
        [6] V F O di trasmissione
        [7] Split
        [8] Scostamento del ponte ripetitore
        [9] Sintonia fine di ricezione
        [10] Sintonia fine di trasmissione
        [11] Potenza di trasmissione
        [12] C T C S S in trasmissione
        [13] C T C S S in ricezione
        [14] D C S in trasmissione
        [15] D C S in ricezione
        [16] Codifica C T C S S
        [17] Decodifica C T C S S
        [20] Tasto P T T
        [21] Rilevamento della portante
        [100] Guadagno audio
        [101] Guadagno a radiofrequenza
        [102] Guadagno microfonico
        [103] Squelch
        [104] Compressione
        [105] Controllo automatico di guadagno
        [106] Spostamento della media frequenza
        [107] Preamplificatore
        [108] Attenuatore
        [109] Riduzione del rumore
        [110] Filtro notch
        [111] Velocità del manipolatore
        [200] Antenna
        [300] Soppressore di disturbi impulsivi
        [301] Riduzione del rumore attiva
        [302] Notch automatico
        [303] Notch manuale
        [304] Compressore attivo
        [305] Accordatore d'antenna attivo
        [306] Monitor
        [307] Sintonia fine di ricezione attiva
        [308] Sintonia fine di trasmissione attiva
        [400] Sorgente di codifica
        [401] Sorgente del segnale da decodificare
        [402] Sorgente di programmazione del decodificatore
        [403] D C S invertito in trasmissione
        [404] D C S invertito in ricezione
       *[other] Impostazione { $selector }
        }
    .morse = IMP { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts }: { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Impostazioni richieste.
        [applied] Impostazioni applicate.
        [observed] Impostazioni rilevate.
       *[memory] Impostazioni in memoria.
        } { $available ->
        [0] Non disponibile.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] RICH
        [applied] APPL
        [observed] RIL
       *[memory] MEM
        } { $available ->
        [0] N A
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Frequenza di ricezione in hertz
        [tx_hz] Frequenza di trasmissione in hertz
        [mode] Modo
        [bandwidth_hz] Banda passante in hertz
        [rx_vfo] V F O di ricezione
        [tx_vfo] V F O di trasmissione
        [split] Split attivo
        [offset_hz] Scostamento in hertz
        [rit_hz] Sintonia fine di ricezione in hertz
        [rit_enabled] Sintonia fine di ricezione attiva
        [xit_hz] Sintonia fine di trasmissione in hertz
        [xit_enabled] Sintonia fine di trasmissione attiva
        [power_mw] Potenza in milliwatt
        [channel] Canale
        [encode_source] Sorgente del codificatore
        [encode_control_source] Sorgente di controllo del codificatore
        [encode_enabled] Codificatore attivo
        [encode_ctcss_tenths_hz] Frequenza C T C S S da codificare in hertz
        [encode_dcs_bits] Codice D C S da codificare
        [encode_inverted] Codifica invertita
        [decode_source] Sorgente del decodificatore
        [decode_control_source] Sorgente di controllo del decodificatore
        [decode_enabled] Decodificatore attivo
        [decode_ctcss_tenths_hz] Frequenza C T C S S da decodificare in hertz
        [decode_dcs_bits] Codice D C S da decodificare
        [decode_inverted] Decodifica invertita
        [tx_inhibited] Trasmissione inibita
        [receive_permitted] Ricezione consentita
        [serviced_ptt] Stato effettivo del P T T
        [running] Scansione in corso
        [paused] Scansione in pausa
        [list] Lista di scansione
        [activity_hold] Scansione in sospeso per attività
        [direction] Direzione di scansione
        [priority] Memoria prioritaria
        [failed_memory] Memoria non riuscita
        [last_error] Ultimo errore di scansione
        [deadline_ms] Prossima azione tra millisecondi
        [skipped] Voci saltate
        [dwell_ms] Permanenza in millisecondi
        [resume_delay_ms] Ritardo di ripresa in millisecondi
       *[memory] Memoria corrente
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BW HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SPLIT
        [offset_hz] OFFSET HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] PWR MW
        [channel] CH
        [encode_source] ENC SRC
        [encode_control_source] ENC CTRL
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC SRC
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT SET
        [running] SCAN
        [paused] PAUSE
        [list] LIST
        [activity_hold] HOLD
        [direction] DIR
        [priority] PRI
        [failed_memory] FAIL MEM
        [last_error] SCAN ERR
        [deadline_ms] NEXT MS
        [skipped] SKIP
        [dwell_ms] DWELL MS
        [resume_delay_ms] RESUME MS
       *[memory] MEM
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Banda laterale superiore
            [4] Banda laterale inferiore
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] D S P del controller
            [2] Esterno
            [3] Radio
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] D S P del controller
            [2] Esterno
            [3] Radio
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] non disponibile
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N A
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Memoria
       *[scans] Lista di scansione
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MEM
       *[scans] SCAN
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, codice { $selector }. Lettura { $read }, scrittura { $write }. Da { $minimum } a { $maximum } { remote-unit.tts }, { $places } decimali.
    .morse = SET { $selector } R { $read } W { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DP { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Codice { $selector }, opzione { $value }.
    .morse = SET { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = Non ci sono altri elementi: { $catalog ->
        [capabilities] impostazioni
        [memories] memorie
       *[scans] liste di scansione
        }.
    .morse = FINE { $catalog ->
        [capabilities] SET
        [memories] MEM
       *[scans] SCAN
        }

dtmf-macro-stopped =
    .text = Macro di comandi interrotta
    .tts = Macro di comandi interrotta
    .morse = MACRO INTERROTTA

phone-authentication =
    .text = { $state ->
        [login] Digitare il numero della casella seguito dal cancelletto
        [password] Digitare la password seguita dal cancelletto
        [authenticated] Accesso alla casella riuscito
        [unavailable] Operazione richiesta non disponibile
        [failed] Comando non riuscito
       *[retry] Accesso non riuscito. Digitare il numero della casella, poi il cancelletto.
        }
    .tts = { $state ->
        [login] Digitare il numero della casella seguito dal cancelletto
        [password] Digitare il codice di accesso seguito dal cancelletto
        [authenticated] Accesso alla casella riuscito
        [unavailable] Operazione richiesta non disponibile
        [failed] Comando non riuscito
       *[retry] Accesso non riuscito. Digitare il numero della casella, poi il cancelletto.
        }
    .morse = { $state ->
        [login] CASELLA CANCELLETTO
        [password] PASSWORD CANCELLETTO
        [authenticated] ACCESSO OK
        [unavailable] OPERAZIONE NON DISP
        [failed] COMANDO FALLITO
       *[retry] ACCESSO FALLITO CASELLA CANCELLETTO
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] Operazione richiesta non disponibile
        [muted] Audio disattivato
        [unmuted] Audio riattivato
        [failed] Comando non riuscito
       *[completed] Comando eseguito
        }
    .morse = { $result ->
        [unavailable] OPERAZIONE NON DISP
        [muted] AUDIO OFF
        [unmuted] AUDIO ON
        [failed] COMANDO FALLITO
       *[completed] COMANDO OK
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] La linea è occupata.
        [unanswered] Nessuna risposta.
        [declined] La chiamata è stata rifiutata.
       *[failed] Non è stato possibile completare la chiamata.
        }
    .morse = CHIAMATA FALLITA

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Digitare il numero della casella seguito da { $terminator }.
        [pin] Digitare il codice di accesso seguito da { $terminator }. { voice-menu-back.tts }
        [retry] Accesso non riuscito. Numero della casella seguito da { $terminator }.
        [menu] { $voice ->
                [shown] Messaggi: 1. Lasciare un messaggio: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Da telefono a radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Annunci: 4.
               *[hidden] { "" }
            } Terminare con { $terminator }.
        [folders] In arrivo: 1. Salvati: 2. { voice-menu-back.tts }
        [inbox] Ascoltare: 1. Saltare: 2. Salvare: 3. Eliminare: 4. { voice-menu-back.tts }
        [empty] Nessun altro messaggio. { voice-menu-back.tts }
        [destination] Numero della casella del destinatario, poi { $terminator }. { voice-menu-back.tts }
        [record-rf] Tenere premuto il P T T per registrare. Rilasciarlo per terminare. { voice-menu-back.tts }
        [record-phone] Parlare dopo il segnale. Per finire premere { $terminator }. { voice-menu-back.tts }
        [review] Registrazione pronta. 1 ascolta, 2 registra di nuovo, 3 { $review_action ->
                [send] invia
               *[save] salva
            }. { voice-menu-back.tts }
        [saved] Salvato.
        [full] Archivio dei messaggi pieno.
        [interval] Intervallo in minuti, poi { $terminator }. { voice-menu-back.tts }
        [announcement] Nuovo annuncio: 0. Annunci esistenti: 1. { voice-menu-back.tts }
       *[unavailable] Operazione richiesta non disponibile.
        }
    .morse = { $state ->
        [mailbox] Digitare il numero della casella seguito da { $terminator }.
        [pin] Digitare il codice di accesso seguito da { $terminator }. { voice-menu-back.morse }
        [retry] Accesso non riuscito. Numero della casella seguito da { $terminator }.
        [menu] { $voice ->
                [shown] Messaggi: 1. Lasciare un messaggio: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Da telefono a radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Annunci: 4.
               *[hidden] { "" }
            } Terminare con { $terminator }.
        [folders] In arrivo: 1. Salvati: 2. { voice-menu-back.morse }
        [inbox] Ascoltare: 1. Saltare: 2. Salvare: 3. Eliminare: 4. { voice-menu-back.morse }
        [empty] Nessun altro messaggio. { voice-menu-back.morse }
        [destination] Numero della casella del destinatario, poi { $terminator }. { voice-menu-back.morse }
        [record-rf] Tenere premuto il P T T per registrare. Rilasciarlo per terminare. { voice-menu-back.morse }
        [record-phone] Parlare dopo il segnale. Per finire premere { $terminator }. { voice-menu-back.morse }
        [review] Registrazione pronta. 1 ascolta, 2 registra di nuovo, 3 { $review_action ->
                [send] invia
               *[save] salva
            }. { voice-menu-back.morse }
        [saved] Salvato.
        [full] Archivio dei messaggi pieno.
        [interval] Intervallo in minuti, poi { $terminator }. { voice-menu-back.morse }
        [announcement] Nuovo annuncio: 0. Annunci esistenti: 1. { voice-menu-back.morse }
       *[unavailable] Operazione richiesta non disponibile.
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Indietro: digitare { $back } zero, poi { $terminator }.
    .morse = Indietro: digitare { $back } zero, poi { $terminator }.

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign } ha un nuovo messaggio.
       *[other] { $callsign } ha { $count } nuovi messaggi.
        }
    .morse = { $count ->
        [one] { $callsign } ha un nuovo messaggio.
       *[other] { $callsign } ha { $count } nuovi messaggi.
        }

voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. Successiva: 1. Intervallo: 2. Sostituisci registrazione: 3. { voice-menu-back.tts }
    .morse = { $name }. Successiva: 1. Intervallo: 2. Sostituisci registrazione: 3. { voice-menu-back.morse }
