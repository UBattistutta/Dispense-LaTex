<div align="center">

# 📚 Dispense U. Battistutta

### Materiale didattico di Matematica e Fisica

*Dispense, appunti ed esercizi ad uso degli studenti — sempre aggiornati*

![Visibilità](https://img.shields.io/badge/visibilit%C3%A0-pubblica-2ea44f)
![Materia](https://img.shields.io/badge/materie-Matematica%20%7C%20Fisica-blue)
![Formato](https://img.shields.io/badge/formato-PDF%20%2F%20LaTeX-orange)

</div> 
---

## 👋 Benvenuti

Questo archivio raccoglie le dispense che preparo per le mie classi. È organizzato per **materia** e **classe**, così da trovare rapidamente il materiale che vi serve. I file vengono aggiornati regolarmente: se una lezione cambia argomento, questa pagina lo riflette entro pochi giorni.

> 💡 **Suggerimento:** salvate nei preferiti il link di questa pagina — è il punto di riferimento unico per tutte le dispense, non serve cercarle altrove.

---

## 🗂️ Indice

- [➗ Matematica](#-matematica)
- [🌀 Fisica](#-fisica)
- [ℹ️ Come è organizzato l'archivio](#ℹ️-come-è-organizzato-larchivio)
- [📬 Contatti](#-contatti)

---

## ➗ Matematica

### Classe 1


### Classe 2


---

## 🌀 Fisica

### Classe 1

### Classe 2

### Classe 3

| Argomento | File |
|---|---|
| Moto armonico | [📄 Apri dispensa](/pdf/Fisica4_MotoArmonico_Dispense.pdf) |

<!-- 👉 Aggiungete qui nuove righe man mano che caricate nuove dispense di Fisica -->

---

## ℹ️ Come è organizzato l'archivio

```
classi/
└── <classe>/<sorgente>.tex
pdf/
├── <pdf compilato>.pdf
└── <classe>/<pdf archiviato>.pdf
```

I sorgenti sono in `classi/<classe>/`; i PDF compilati vengono archiviati nella cartella corrispondente sotto `pdf/`.

### Archiviare un PDF

In VS Code, il pulsante **Build LaTeX project** usa la ricetta `latexmk + archivia PDF`: compila il sorgente e, se si trova sotto `classi/`, archivia il PDF nella cartella della classe e rimuove il relativo `.synctex.gz`. I PDF vengono creati in `pdf/` e i file ausiliari in `build/`. La configurazione è in `.vscode/settings.json`.

Per eseguire l'archiviazione manualmente da PowerShell, dopo aver compilato:

```powershell
.\scripts\archivia-pdf.ps1 "classi\3\Mat3_DispenseRecuperoRettaePc.tex"
```

Il comando copia `pdf\Mat3_DispenseRecuperoRettaePc.pdf` in `pdf\3\Mat3_DispenseRecuperoRettaePc.pdf` e rimuove il relativo file temporaneo `.synctex.gz`.

Se PowerShell blocca l'esecuzione manuale, sblocca una volta lo script con `Unblock-File -LiteralPath ".\scripts\archivia-pdf.ps1"`. La ricetta di VS Code avvia lo script in un processo temporaneo con policy `Bypass`, senza modificare le impostazioni permanenti.

> ⚠️ **Nota:** questo repository contiene solo materiale didattico di consultazione (dispense). Verifiche, soluzioni e griglie di correzione **non** sono qui, ma in un archivio separato ad accesso riservato.

---

## 📬 Contatti

Per segnalare un file mancante, un link rotto o un errore nella dispensa, scrivetemi pure via email o contattatemi a scuola.

<div align="center">

*Ultimo aggiornamento: 25 agosto 2026*

</div>
