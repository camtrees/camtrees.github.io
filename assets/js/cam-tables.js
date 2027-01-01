(() => {
  'use strict';

  // Convert database values into consistent strings for searching and display.
  const normalise = (value) => String(value ?? '').trim().toLocaleLowerCase();
  const rawValue = (row, key) => String(row[key] ?? '').trim();
  const yesNoValue = (value) => ['true', 't', 'yes', 'y', '1'].includes(normalise(value)) ? 'Yes' : ['false', 'f', 'no', 'n', '0'].includes(normalise(value)) ? 'No' : '';
  let dialogNumber = 0;

  // Open an HTML dialog, with a fallback for browsers lacking showModal().
  function showDialog(dialog) {
    if (typeof dialog.showModal === 'function' && !dialog.open) dialog.showModal();
    else dialog.setAttribute('open', '');
  }

  function displayValue(row, column) {
    // Never turn the public ciphertext object into a searchable string.
    if (column.encrypted && row[column.key] && typeof row[column.key] === 'object') return 'Encrypted…';
    const value = rawValue(row, column.key);
    return column.type === 'boolean' ? yesNoValue(value) : value;
  }

  // Permit only normal web addresses before turning database text into a link.
  function safeWebUrl(value) {
    try {
      const url = new URL(value);
      return ['https:', 'http:'].includes(url.protocol) ? url.href : '';
    } catch (_) {
      return '';
    }
  }

  // Build presentation-only map links from a record's coordinates. These URLs
  // are never stored in PostgreSQL or the exported public JSON.
  function coordinateMapUrl(row, column) {
    const latitudeValue = rawValue(row, column.latitudeKey || 'latitude');
    const longitudeValue = rawValue(row, column.longitudeKey || 'longitude');
    const latitude = Number(latitudeValue);
    const longitude = Number(longitudeValue);
    if (!latitudeValue || !longitudeValue || !Number.isFinite(latitude) || !Number.isFinite(longitude)
      || Math.abs(latitude) > 90 || Math.abs(longitude) > 180) return '';

    const coordinates = `${latitudeValue},${longitudeValue}`;
    const label = (column.locationLabelKeys || ['site', 'tag_id'])
      .map((key) => rawValue(row, key)).filter(Boolean).join(' – ');
    if (column.provider === 'google') {
      const url = new URL('https://www.google.com/maps/search/');
      url.searchParams.set('api', '1');
      url.searchParams.set('query', coordinates);
      return url.href;
    }
    if (column.provider === 'apple') {
      const url = new URL('https://maps.apple.com/');
      url.searchParams.set('ll', coordinates);
      if (label) url.searchParams.set('q', label);
      return url.href;
    }
    return '';
  }

  // A touch-first device with a phone-sized short screen edge keeps 28px
  // markers in either orientation. Other devices use the viewport breakpoints.
  const mapMarkerSize = () => {
    const touchFirst = window.matchMedia('(pointer: coarse)').matches || navigator.maxTouchPoints > 0;
    const shortScreenEdge = Math.min(window.screen.width, window.screen.height);
    if (touchFirst && shortScreenEdge <= 767) return 28;
    return window.innerWidth <= 767 ? 28 : window.innerWidth <= 1024 ? 22 : 14;
  };

  // Resize existing markers in place when the viewport changes.
  function responsiveMapMarker(marker, resize) {
    marker.resizeCamMarker = resize;
    marker.on('add', resize);
    return marker;
  }

  // Use one shared icon builder so Hub records and Hub reference points have
  // the same black triangle and permanently visible name.
  function createHubTriangleIcon(labelText, size = mapMarkerSize()) {
    const content = document.createElement('div');
    content.className = 'cam-hub-center-marker';
    const triangle = document.createElement('span');
    triangle.className = 'cam-hub-center-marker__triangle';
    triangle.setAttribute('aria-hidden', 'true');
    triangle.style.width = `${size}px`; triangle.style.height = `${size}px`;
    const label = document.createElement('span');
    label.className = 'cam-hub-center-marker__label';
    label.textContent = labelText || 'Hub';
    content.append(triangle, label);
    return window.L.divIcon({
      className: 'cam-hub-center-icon',
      html: content,
      iconSize: [size, size],
      iconAnchor: [size / 2, size / 2]
    });
  }

  // Create a compact square marker whose fill can be configured per table.
  function createSquareMarkerIcon(fillColor, size = mapMarkerSize()) {
    const square = document.createElement('span');
    square.className = 'cam-map-square-marker';
    square.style.backgroundColor = fillColor;
    square.style.width = `${size}px`; square.style.height = `${size}px`;
    return window.L.divIcon({
      className: 'cam-map-square-icon',
      html: square,
      iconSize: [size, size],
      iconAnchor: [size / 2, size / 2]
    });
  }

  // Add plain text, a stored website URL, or a generated coordinate map link.
  function appendValue(container, row, column) {
    const value = displayValue(row, column);
    if (column.encrypted && row[column.key] && typeof row[column.key] === 'object') {
      container.classList.add('cam-table__encrypted--locked');
      const placeholder = document.createElement('span');
      placeholder.className = 'cam-table__encrypted-placeholder';
      placeholder.textContent = 'Encrypted…';
      container.append(placeholder);
      return;
    }
    if (column.encrypted && !container.classList.contains('cam-table__encrypted--locked')) {
      container.classList.add('cam-table__encrypted--unlocked');
    }
    const url = column.type === 'url' ? safeWebUrl(value)
      : column.type === 'map-link' ? coordinateMapUrl(row, column) : '';
    if (url) {
      const link = document.createElement('a');
      link.className = 'cam-table__url';
      link.href = url;
      link.target = '_blank';
      link.rel = 'noopener noreferrer';
      link.textContent = column.linkLabel || value;
      link.setAttribute('aria-label', `${column.linkLabel || column.label} (opens in a new tab)`);
      container.append(link);
    } else {
      container.textContent = value || '—';
    }
  }

  // Compare two records using the configured type and direction. Missing values
  // always sort last; their position does not reverse for descending order.
  function compareRows(left, right, column, direction) {
    const a = rawValue(left, column.key);
    const b = rawValue(right, column.key);
    if (!a || !b) return a ? -1 : b ? 1 : 0;
    let comparison;
    if (column.type === 'number') comparison = Number(a) - Number(b);
    else if (column.type === 'date') comparison = Date.parse(a) - Date.parse(b);
    // Tag ID is explicitly text, so numeric collation is intentionally disabled.
    else comparison = a.localeCompare(b, undefined, { numeric: false, sensitivity: 'base' });
    return direction === 'asc' ? comparison : -comparison;
  }

  // Quote a value according to CSV rules, including embedded quotation marks.
  function csvCell(value) {
    return `"${String(value ?? '').replace(/"/g, '""')}"`;
  }

  // Build a UTF-8 CSV file in the browser and start the user's download.
  function downloadCsv(records, columns, filename) {
    const lines = [
      columns.map((column) => csvCell(column.label)).join(','),
      ...records.map((record) => columns.map((column) => csvCell(displayValue(record, column))).join(','))
    ];
    const blob = new Blob([`\uFEFF${lines.join('\r\n')}\r\n`], { type: 'text/csv;charset=utf-8' });
    const url = URL.createObjectURL(blob);
    const link = document.createElement('a');
    link.href = url;
    link.download = filename;
    document.body.append(link);
    link.click();
    link.remove();
    window.setTimeout(() => URL.revokeObjectURL(url), 0);
  }

  // Build a checkbox menu whose choices are populated from the downloaded JSON.
  // Split list-valued cells only when the column explicitly requests it.
  // Ordinary text and Boolean filters continue to match whole cell values.
  function multiFilterValues(value, column) {
    const text = String(value ?? '').trim();
    return column.filterSeparator
      ? text.split(column.filterSeparator).map((part) => part.trim()).filter(Boolean)
      : [text];
  }

  function createMultiFilter(column, refresh) {
    const filter = document.createElement('details');
    filter.className = 'cam-table__multi-filter';
    const summary = document.createElement('summary');
    const options = document.createElement('div');
    options.className = 'cam-table__multi-filter-options';
    const choices = document.createElement('div');
    const clear = document.createElement('button');
    clear.type = 'button'; clear.textContent = 'Clear selections';
    options.setAttribute('role', 'group');
    options.setAttribute('aria-label', `${column.label} filter choices`);
    options.append(choices, clear); filter.append(summary, options);
    const selectedValues = new Set();

    // Place an open menu at page level so a short or horizontally scrolled
    // table cannot clip its choices. Fixed positioning keeps it aligned with
    // the filter button while any ancestor scroll containers move.
    const positionOptions = () => {
      if (!filter.open || options.parentElement !== document.body) return;
      const gap = 4;
      const edge = 8;
      const summaryRect = summary.getBoundingClientRect();
      // Give long choices room to display while still fitting narrow screens.
      const menuWidth = Math.min(Math.max(summaryRect.width, 352), window.innerWidth - (edge * 2));
      const roomBelow = window.innerHeight - summaryRect.bottom - gap - edge;
      const roomAbove = summaryRect.top - gap - edge;
      const placeBelow = roomBelow >= Math.min(256, roomAbove);
      const availableHeight = Math.max(80, placeBelow ? roomBelow : roomAbove);

      options.style.width = `${menuWidth}px`;
      options.style.maxHeight = `${Math.min(256, availableHeight)}px`;
      options.style.left = `${Math.min(Math.max(edge, summaryRect.left), window.innerWidth - menuWidth - edge)}px`;
      if (placeBelow) {
        options.style.top = `${summaryRect.bottom + gap}px`;
        options.style.bottom = 'auto';
      } else {
        options.style.top = 'auto';
        options.style.bottom = `${window.innerHeight - summaryRect.top + gap}px`;
      }
    };

    const restoreOptions = () => {
      if (options.parentElement === document.body) filter.append(options);
      options.classList.remove('cam-table__multi-filter-options--portal');
      options.removeAttribute('style');
    };

    filter.addEventListener('toggle', () => {
      if (filter.open) {
        document.body.append(options);
        options.classList.add('cam-table__multi-filter-options--portal');
        options.scrollLeft = 0;
        positionOptions();
      } else restoreOptions();
    });
    window.addEventListener('resize', positionOptions);
    document.addEventListener('scroll', positionOptions, true);
    document.addEventListener('pointerdown', (event) => {
      if (filter.open && !filter.contains(event.target) && !options.contains(event.target)) filter.open = false;
    });
    document.addEventListener('keydown', (event) => {
      if (filter.open && event.key === 'Escape') {
        filter.open = false;
        summary.focus();
      }
    });

    // An empty selection means All; otherwise values use exact OR matching.
    const updateSummary = () => {
      const text = selectedValues.size ? `${selectedValues.size} selected` : 'All';
      summary.textContent = text;
      summary.setAttribute('aria-label', `Filter ${column.label}: ${text}`);
    };
    filter.matchesValue = (value) => !selectedValues.size
      || multiFilterValues(value, column).some((part) => selectedValues.has(normalise(part)));
    filter.populateOptions = (records) => {
      const uniqueValues = new Map();
      records.forEach((record) => {
        multiFilterValues(displayValue(record, column), column).forEach((value) => {
          // An optional label makes missing values selectable without changing their stored value.
          const label = value || column.filterBlankLabel;
          if (label && !uniqueValues.has(normalise(value))) uniqueValues.set(normalise(value), label);
        });
      });
      choices.replaceChildren();
      // Put a configured missing-value choice first, then sort named values alphabetically.
      [...uniqueValues].sort((left, right) => {
        if (left[0] === '') return -1;
        if (right[0] === '') return 1;
        return left[1].localeCompare(right[1], undefined, { sensitivity: 'base' });
      }).forEach(([value, labelText]) => {
        const label = document.createElement('label');
        const checkbox = document.createElement('input');
        checkbox.type = 'checkbox'; checkbox.value = value;
        checkbox.addEventListener('change', () => {
          if (checkbox.checked) selectedValues.add(value);
          else selectedValues.delete(value);
          updateSummary();
          refresh();
        });
        label.append(checkbox, document.createTextNode(labelText));
        choices.append(label);
      });
    };
    clear.addEventListener('click', () => {
      filter.resetSelections();
      refresh();
    });
    filter.resetSelections = () => {
      selectedValues.clear();
      choices.querySelectorAll('input[type="checkbox"]').forEach((checkbox) => { checkbox.checked = false; });
      updateSummary();
    };
    updateSummary();
    return filter;
  }

  // Build a searchable dialog for columns whose large number of values would
  // make an ordinary dropdown cumbersome, such as Mother Tree and Father Tree.
  function createDialogMultiFilter(column, refresh) {
    const openButton = document.createElement('button');
    openButton.type = 'button'; openButton.className = 'cam-table__dialog-filter';
    const dialog = document.createElement('dialog');
    dialog.className = 'cam-filter-dialog';
    const title = document.createElement('h2'); title.textContent = `Filter ${column.label}`;
    const intro = document.createElement('p'); intro.textContent = 'Select one or more values to display.';
    const searchLabel = document.createElement('label'); searchLabel.className = 'cam-filter-dialog__search';
    searchLabel.append(document.createTextNode(`Search ${column.label} values`));
    const search = document.createElement('input'); search.type = 'search'; search.autocomplete = 'off';
    searchLabel.append(search);
    const choices = document.createElement('div'); choices.className = 'cam-filter-dialog__choices';
    const selectedValues = new Set();
    const availableValues = new Map();

    const updateSummary = () => {
      let text = `${selectedValues.size} selected`;
      if (selectedValues.size === availableValues.size
        && [...availableValues.keys()].every((value) => selectedValues.has(value))) text = 'All';
      else if (!selectedValues.size) text = 'None';
      openButton.textContent = text;
      openButton.setAttribute('aria-label', `Filter ${column.label}: ${text}`);
    };

    const renderChoices = () => {
      const term = normalise(search.value);
      choices.replaceChildren();
      [...availableValues]
        .filter(([, labelText]) => !term || normalise(labelText).includes(term))
        .sort((left, right) => left[1].localeCompare(right[1], undefined, { sensitivity: 'base' }))
        .forEach(([value, labelText]) => {
          const label = document.createElement('label');
          const checkbox = document.createElement('input');
          checkbox.type = 'checkbox'; checkbox.value = value; checkbox.checked = selectedValues.has(value);
          checkbox.addEventListener('change', () => {
            if (checkbox.checked) selectedValues.add(value);
            else selectedValues.delete(value);
            updateSummary();
            openButton.onSelectionChange?.();
            refresh();
          });
          label.append(checkbox, document.createTextNode(labelText));
          choices.append(label);
        });
      if (!choices.childElementCount) {
        const empty = document.createElement('p'); empty.textContent = 'No values match this search.'; choices.append(empty);
      }
    };

    const showAll = document.createElement('button'); showAll.type = 'button'; showAll.textContent = 'Show All';
    showAll.addEventListener('click', () => {
      selectedValues.clear(); availableValues.forEach((_, value) => selectedValues.add(value));
      openButton.onSelectionChange?.();
      renderChoices(); updateSummary(); refresh();
    });
    const hideAll = document.createElement('button'); hideAll.type = 'button'; hideAll.textContent = 'Hide All';
    hideAll.addEventListener('click', () => {
      selectedValues.clear(); openButton.onSelectionChange?.(); renderChoices(); updateSummary(); refresh();
    });
    const close = document.createElement('button'); close.type = 'button'; close.textContent = 'Close';
    close.addEventListener('click', () => dialog.close());
    const footerActions = document.createElement('div'); footerActions.className = 'cam-filter-dialog__footer-actions'; footerActions.append(showAll, hideAll);
    const footer = document.createElement('div'); footer.className = 'cam-filter-dialog__footer'; footer.append(footerActions, close);
    dialog.append(title, intro, searchLabel, choices, footer); document.body.append(dialog);

    search.addEventListener('input', renderChoices);
    openButton.addEventListener('click', () => {
      search.value = ''; renderChoices(); showDialog(dialog); close.focus({ preventScroll: true });
    });
    dialog.addEventListener('click', (event) => { if (event.target === dialog) dialog.close(); });
    openButton.matchesValue = (value) => selectedValues.has(normalise(value));
    openButton.populateOptions = (records) => {
      availableValues.clear();
      records.forEach((record) => {
        const displayed = displayValue(record, column);
        const value = normalise(displayed);
        if (!availableValues.has(value)) availableValues.set(value, displayed || '(Blank)');
      });
      selectedValues.clear();
      availableValues.forEach((_, value) => selectedValues.add(value));
      renderChoices(); updateSummary();
    };
    openButton.resetSelections = () => {
      selectedValues.clear();
      availableValues.forEach((_, value) => selectedValues.add(value));
      search.value = ''; renderChoices(); updateSummary();
    };
    // A linked page may start with one exact option selected, even if absent.
    openButton.selectExactValue = (value) => {
      selectedValues.clear();
      selectedValues.add(normalise(value));
      renderChoices(); updateSummary();
    };
    updateSummary();
    return openButton;
  }

  // Boolean fields use All/Yes/No, configured multi-filters use checkboxes,
  // and all remaining columns use a normal search box.
  function createFilter(column, refresh) {
    if (column.filter === 'dialog-multi') return createDialogMultiFilter(column, refresh);
    if (column.filter === 'multi') return createMultiFilter(column, refresh);
    if (column.type === 'boolean') {
      const filter = document.createElement('select');
      filter.setAttribute('aria-label', `Filter ${column.label}`);
      [['', 'All'], ['Yes', 'Yes'], ['No', 'No']].forEach(([value, label]) => {
        const option = new Option(label, value); filter.add(option);
      });
      filter.addEventListener('change', refresh);
      return filter;
    }
    const filter = document.createElement('input');
    filter.type = 'search'; filter.placeholder = `Filter ${column.label}`;
    filter.setAttribute('aria-label', `Filter ${column.label}`);
    filter.addEventListener('input', refresh);
    return filter;
  }

  // Create one reusable dialog that displays a selected row vertically and
  // navigates through the table's complete current filtered-and-sorted list.
  function createRecordDialog(columns, getRecords, isLocked = () => false, relatedLinks = []) {
    dialogNumber += 1;
    const dialog = document.createElement('dialog');
    dialog.className = 'cam-record-dialog';
    const title = document.createElement('h2');
    title.id = `cam-record-dialog-title-${dialogNumber}`;
    title.textContent = 'Record Details';
    const close = document.createElement('button');
    close.type = 'button'; close.className = 'cam-record-dialog__close'; close.textContent = 'Close';
    const print = document.createElement('button');
    print.type = 'button'; print.className = 'cam-record-dialog__print'; print.textContent = 'Print Record';
    const headerActions = document.createElement('div');
    headerActions.className = 'cam-record-dialog__header-actions';
    // Links are configured per table and always follow the currently displayed record.
    const relatedButtons = relatedLinks.map((link) => {
      const button = document.createElement('a');
      button.className = 'cam-record-dialog__related-link';
      button.textContent = link.label;
      button.target = '_blank'; button.rel = 'noopener noreferrer';
      headerActions.append(button);
      return { link, button };
    });
    if (relatedButtons.length) dialog.classList.add('cam-record-dialog--related');
    headerActions.append(print, close);
    const header = document.createElement('div');
    header.className = 'cam-record-dialog__header'; header.append(title, headerActions);
    const details = document.createElement('dl');
    details.className = 'cam-record-dialog__details';
    const previous = document.createElement('button');
    previous.type = 'button'; previous.className = 'cam-record-dialog__previous'; previous.textContent = '‹ Previous Record';
    const position = document.createElement('span');
    position.className = 'cam-record-dialog__position'; position.setAttribute('aria-live', 'polite');
    const next = document.createElement('button');
    next.type = 'button'; next.className = 'cam-record-dialog__next'; next.textContent = 'Next Record ›';
    const footer = document.createElement('div');
    footer.className = 'cam-record-dialog__footer'; footer.append(previous, position, next);
    dialog.setAttribute('aria-labelledby', title.id); dialog.append(header, details, footer); document.body.append(dialog);

    // A separate print copy avoids printing the dialog's scroll viewport and
    // keeps the existing filtered-table print mode unchanged.
    const printSheet = document.createElement('section');
    printSheet.className = 'cam-record-print';
    document.body.append(printSheet);

    let currentRecords = [];
    let currentIndex = -1;

    // Replace the vertical details without closing and reopening the dialog.
    const showRecordAt = (index) => {
      if (index < 0 || index >= currentRecords.length) return;
      currentIndex = index;
      const record = currentRecords[currentIndex];
      relatedButtons.forEach(({ link, button }) => {
        const url = new URL(link.url, window.location.href);
        const parameters = link.parameters || [{ key: link.key, parameter: link.parameter }];
        const values = parameters.map(({ key, parameter }) => ({ parameter, value: rawValue(record, key) }));
        const complete = values.every(({ value }) => value !== '');
        values.forEach(({ parameter, value }) => url.searchParams.set(parameter, value));
        button.hidden = !complete;
        if (complete) button.href = url.href;
        else button.removeAttribute('href');
      });
      details.replaceChildren();
      columns.forEach((column) => {
        const label = document.createElement('dt'); label.textContent = column.label;
        const value = document.createElement('dd');
        if (column.encrypted) {
          const stateClass = isLocked() ? 'cam-table__encrypted--locked' : 'cam-table__encrypted--unlocked';
          label.classList.add(stateClass);
          value.classList.add(stateClass);
        }
        appendValue(value, record, column);
        details.append(label, value);
      });
      details.scrollTop = 0;
      previous.disabled = currentIndex === 0;
      next.disabled = currentIndex === currentRecords.length - 1;
      position.textContent = `Record ${currentIndex + 1} of ${currentRecords.length}`;
    };

    const closeDialog = () => {
      if (typeof dialog.close === 'function') dialog.close();
      else dialog.removeAttribute('open');
    };
    close.addEventListener('click', closeDialog);
    print.addEventListener('click', () => {
      const printTitle = document.createElement('h1');
      printTitle.textContent = 'Record Details';
      printSheet.replaceChildren(printTitle, details.cloneNode(true));
      document.body.classList.add('cam-print-record');
      // Keep print() inside the click handler for Safari's user-gesture rule.
      window.print();
    });
    window.addEventListener('afterprint', () => {
      document.body.classList.remove('cam-print-record');
      printSheet.replaceChildren();
    });
    dialog.addEventListener('click', (event) => { if (event.target === dialog) closeDialog(); });
    previous.addEventListener('click', () => showRecordAt(currentIndex - 1));
    next.addEventListener('click', () => showRecordAt(currentIndex + 1));
    dialog.addEventListener('keydown', (event) => {
      if (event.altKey || event.ctrlKey || event.metaKey || event.shiftKey) return;
      if (event.key === 'ArrowLeft' && !previous.disabled) {
        event.preventDefault(); showRecordAt(currentIndex - 1);
      } else if (event.key === 'ArrowRight' && !next.disabled) {
        event.preventDefault(); showRecordAt(currentIndex + 1);
      }
    });

    const open = (record) => {
      currentRecords = getRecords();
      currentIndex = currentRecords.indexOf(record);
      // Map callers normally pass the same record objects as the table. Keep a
      // safe one-record fallback in case a future caller supplies another object.
      if (currentIndex < 0) { currentRecords = [record]; currentIndex = 0; }
      showRecordAt(currentIndex);
      showDialog(dialog);
      // Make Close the initial keyboard action, rather than Print Record.
      close.focus({ preventScroll: true });
    };
    // Relocking a protected table also removes previously shown plaintext
    // from this reusable dialog and its temporary print copy.
    open.clear = () => {
      closeDialog();
      currentRecords = [];
      currentIndex = -1;
      details.replaceChildren();
      printSheet.replaceChildren();
    };
    return open;
  }

  // Decode an encrypted JSON field only after a user supplies the shared key.
  // The secret and derived CryptoKey remain in memory, never in browser storage.
  function base64Bytes(value) {
    return Uint8Array.from(atob(value), (character) => character.charCodeAt(0));
  }

  async function decryptRecords(records, metadata, passphrase) {
    if (!window.crypto || !window.crypto.subtle || metadata.version !== 1
      || metadata.algorithm !== 'AES-256-GCM' || metadata.kdf !== 'PBKDF2-SHA-256'
      || !Number.isInteger(metadata.iterations) || metadata.iterations < 100000
      || metadata.iterations > 1000000) {
      throw new Error('Unsupported encrypted data format');
    }
    const keyMaterial = await window.crypto.subtle.importKey(
      'raw', new TextEncoder().encode(passphrase), 'PBKDF2', false, ['deriveKey']
    );
    const key = await window.crypto.subtle.deriveKey(
      { name: 'PBKDF2', salt: base64Bytes(metadata.salt), iterations: metadata.iterations, hash: 'SHA-256' },
      keyMaterial, { name: 'AES-GCM', length: 256 }, false, ['decrypt']
    );
    const decoder = new TextDecoder('utf-8', { fatal: true });
    const encoder = new TextEncoder();
    const check = await window.crypto.subtle.decrypt(
      { name: 'AES-GCM', iv: base64Bytes(metadata.check.nonce), additionalData: encoder.encode(metadata.context) },
      key, base64Bytes(metadata.check.ciphertext)
    );
    if (decoder.decode(check) !== 'cam-data-unlock-v1') throw new Error('Incorrect key');
    const unlocked = [];
    for (const [index, record] of records.entries()) {
      const copy = { ...record };
      for (const column of metadata.columns) {
        const field = record[column];
        if (field === null) continue;
        if (!field || typeof field !== 'object') throw new Error('Invalid encrypted field');
        const context = encoder.encode(`${metadata.context}:${column}:${index}`);
        const plaintext = await window.crypto.subtle.decrypt(
          { name: 'AES-GCM', iv: base64Bytes(field.nonce), additionalData: context },
          key, base64Bytes(field.ciphertext)
        );
        copy[column] = decoder.decode(plaintext);
      }
      unlocked.push(copy);
    }
    return unlocked;
  }

  // Create the Leaflet dialog used by any table with map configuration.
  function createMapDialog(openRecordDialog, mapConfig = {}) {
    // General table and popup settings are shared by every map theme.
    const singular = mapConfig.singular || 'tree';
    const plural = mapConfig.plural || `${singular}s`;
    const overlayConfigs = Array.isArray(mapConfig.overlays) ? mapConfig.overlays : [];
    const popupTitleKey = mapConfig.popupTitleKey || 'site';
    const popupFields = mapConfig.popupFields || [
      { key: 'tag_id', label: 'Tag ID' },
      { key: 'latest_health', label: 'Health' }
    ];

    // Older single-theme configurations still work for tables such as CAM Sites.
    const legacyTheme = {
      label: mapConfig.legendTitle || 'Legend',
      markerStyleKey: mapConfig.markerStyleKey || '',
      markerStyles: mapConfig.markerStyles || {},
      defaultMarkerStyle: mapConfig.defaultMarkerStyle || { order: -1, color: '#2f6b3a', fillColor: '#5eaa6c' }
    };
    const themes = mapConfig.themes || { default: legacyTheme };
    const themeKeys = Object.keys(themes);
    const defaultThemeKey = themes[mapConfig.defaultTheme] ? mapConfig.defaultTheme : themeKeys[0];
    const hasThemeSelector = themeKeys.length > 1;
    const hasLegend = themeKeys.some((key) => {
      const theme = themes[key];
      return Object.values(theme.markerStyles || {}).some((style) => style.label) || theme.defaultMarkerStyle?.label;
    });

    // Build the dialog once; its markers and status are refreshed each time it opens.
    dialogNumber += 1;
    const themeControlName = `cam-map-theme-${dialogNumber}`;
    const dialog = document.createElement('dialog');
    dialog.className = 'cam-map-dialog';
    const title = document.createElement('h2'); title.textContent = 'Map View';
    const close = document.createElement('button'); close.type = 'button'; close.className = 'cam-map-dialog__close'; close.textContent = 'Close';
    const header = document.createElement('div'); header.className = 'cam-map-dialog__header'; header.append(title, close);
    const status = document.createElement('p'); status.className = 'cam-map-dialog__status'; status.setAttribute('aria-live', 'polite');
    const canvas = document.createElement('div'); canvas.className = 'cam-map-dialog__map'; canvas.setAttribute('aria-label', `Map of filtered ${plural}`);
    dialog.append(header, status, canvas); document.body.append(dialog);

    const closeDialog = () => {
      if (typeof dialog.close === 'function') dialog.close();
      else dialog.removeAttribute('open');
    };
    close.addEventListener('click', closeDialog);
    dialog.addEventListener('click', (event) => { if (event.target === dialog) closeDialog(); });

    let map; let markers; let legendContainer; let legendHeading; let legendList; let userLocationLayer;
    let activeThemeKey = defaultThemeKey;
    let currentRecords = [];
    const themeInputs = new Map();
    const defaultOverlayLayers = [];

    // Refresh the legend whenever the user changes the marker-color theme.
    function updateLegend(theme, points) {
      if (!legendHeading || !legendList) return;
      const defaultStyle = theme.defaultMarkerStyle || legacyTheme.defaultMarkerStyle;
      const plottedStyles = new Set(points.map((point) => point.markerStyle));
      const entries = Object.values(theme.markerStyles || {})
        .concat(defaultStyle.label ? [defaultStyle] : [])
        // Only explain colors that are actually visible in the current map.
        .filter((style) => style.label && plottedStyles.has(style))
        .sort((left, right) => (left.legendOrder ?? left.order) - (right.legendOrder ?? right.order));
      legendHeading.textContent = theme.legendTitle || theme.label || 'Legend';
      legendContainer.hidden = !entries.length;
      legendList.replaceChildren();
      entries.forEach((style) => {
        const item = document.createElement('li');
        const swatch = document.createElement('span');
        swatch.className = 'cam-map-legend__swatch';
        swatch.style.backgroundColor = style.fillColor;
        swatch.style.borderColor = style.color;
        swatch.setAttribute('aria-hidden', 'true');
        item.append(swatch, document.createTextNode(style.label));
        legendList.append(item);
      });
    }

    // Redraw the same table-filtered records using the selected map theme.
    function drawMap(records) {
      const theme = themes[activeThemeKey];
      const markerStyleKey = theme.markerStyleKey || '';
      const markerStyles = theme.markerStyles || {};
      const defaultMarkerStyle = theme.defaultMarkerStyle || legacyTheme.defaultMarkerStyle;
      const includeValues = (theme.includeValues || []).map(normalise);
      markers.clearLayers();
      map.closePopup();

      // Discard invalid coordinates and, when configured, unwanted theme values.
      const points = records.map((record, sourceIndex) => {
        const latitudeValue = rawValue(record, 'latitude');
        const longitudeValue = rawValue(record, 'longitude');
        // A map can color points by the first populated assignment field.
        const styleName = theme.markerStylePresenceKeys
          ? theme.markerStylePresenceKeys.find((key) => rawValue(record, key)) || ''
          : markerStyleKey ? normalise(rawValue(record, markerStyleKey)) : '';
        const markerStyle = markerStyles[styleName] || defaultMarkerStyle;
        return { record, sourceIndex, styleName, markerStyle, latitudeValue, longitudeValue, latitude: Number(latitudeValue), longitude: Number(longitudeValue) };
      }).filter((point) => (!includeValues.length || includeValues.includes(point.styleName)) && point.latitudeValue && point.longitudeValue && Number.isFinite(point.latitude) && Number.isFinite(point.longitude) && Math.abs(point.latitude) <= 90 && Math.abs(point.longitude) <= 180)
        // Later groups are drawn last so their overlapping pins stay visible.
        .sort((left, right) => (left.markerStyle.order - right.markerStyle.order) || (left.sourceIndex - right.sourceIndex));

      // The legend describes only marker categories present after filtering.
      updateLegend(theme, points);

      // Group coincident hometown coordinates so every volunteer can be opened.
      const markerGroups = new Map();
      points.forEach((point) => {
        const key = mapConfig.groupByCoordinates
          ? `${point.latitude},${point.longitude}` : point.sourceIndex;
        if (!markerGroups.has(key)) markerGroups.set(key, []);
        markerGroups.get(key).push(point);
      });

      // Create each marker popup without inserting untrusted database HTML.
      markerGroups.forEach((group) => {
        const point = group[0];
        const popup = document.createElement('div');
        const popupTitle = document.createElement('strong'); popupTitle.textContent = rawValue(point.record, popupTitleKey) || `Unknown ${singular}`;
        const detailButton = document.createElement('button');
        detailButton.type = 'button'; detailButton.className = 'cam-map-dialog__record-button'; detailButton.textContent = 'View Full Record';
        detailButton.addEventListener('click', () => {
          map.closePopup();
          openRecordDialog(point.record);
        });
        popup.append(popupTitle);
        popupFields.forEach((field) => {
          popup.append(
            document.createElement('br'),
            document.createTextNode(`${field.label}: ${rawValue(point.record, field.key) || '—'}`)
          );
        });
        if (mapConfig.groupByCoordinates) {
          const count = document.createElement('div');
          count.textContent = `${group.length} ${group.length === 1 ? singular : plural}`;
          popup.append(count);
          group.forEach((entry) => {
            const button = document.createElement('button');
            button.type = 'button';
            button.className = 'cam-map-dialog__record-button';
            button.textContent = `View ${rawValue(entry.record, mapConfig.groupRecordLabelKey) || singular}`;
            button.addEventListener('click', () => { map.closePopup(); openRecordDialog(entry.record); });
            popup.append(document.createElement('br'), button);
          });
        } else popup.append(document.createElement('br'), detailButton);
        // Hubs use labeled triangles, Sites use configured squares, and
        // tables without a special setting retain circular record markers.
        let marker;
        if (mapConfig.recordMarkerType === 'hubTriangle') {
          const label = rawValue(point.record, popupTitleKey) || 'Hub';
          marker = window.L.marker([point.latitude, point.longitude], { icon: createHubTriangleIcon(label) });
          responsiveMapMarker(marker, () => marker.setIcon(createHubTriangleIcon(label)));
        } else if (mapConfig.recordMarkerType === 'square') {
          const fillColor = mapConfig.recordMarkerFillColor || point.markerStyle.fillColor;
          marker = window.L.marker([point.latitude, point.longitude], { icon: createSquareMarkerIcon(fillColor) });
          responsiveMapMarker(marker, () => marker.setIcon(createSquareMarkerIcon(fillColor)));
        } else {
          marker = window.L.circleMarker([point.latitude, point.longitude], {
              radius: (mapMarkerSize() - 1.5) / 2,
              color: point.markerStyle.color,
              fillColor: point.markerStyle.fillColor,
              fillOpacity: .9,
              weight: 1.5
          });
          responsiveMapMarker(marker, () => marker.setRadius((mapMarkerSize() - 1.5) / 2));
        }
        marker.bindPopup(popup).addTo(markers);
      });

      const noun = records.length === 1 ? singular : plural;
      status.textContent = `${points.length} of ${records.length} filtered ${noun} ${theme.statusSuffix || 'mapped.'}`;

      // Wait for the dialog to receive its final size before fitting the map.
      requestAnimationFrame(() => requestAnimationFrame(() => {
        map.invalidateSize({ animate: false, pan: false });
        if (points.length === 1) map.setView([points[0].latitude, points[0].longitude], 17, { animate: false });
        else if (points.length > 1) map.fitBounds(points.map((point) => [point.latitude, point.longitude]), { padding: [24, 24], maxZoom: 17, animate: false });
        else map.setView([45.25, -69.45], 6, { animate: false });
        // Safari can finish sizing a dialog after the first two paint frames.
        window.setTimeout(() => map.invalidateSize({ animate: false, pan: false }), 150);
      }));
    }

    return (records) => {
      if (!window.L) {
        status.textContent = 'The map library could not be loaded. Check that your browser can load unpkg.com.';
        showDialog(dialog);
        return;
      }
      try {
        if (!map) {
          // Initialize Leaflet only on the first click and offer four base maps.
          map = window.L.map(canvas);
          let previousMarkerSize = mapMarkerSize();
          window.addEventListener('resize', () => {
            const size = mapMarkerSize();
            if (size === previousMarkerSize) return;
            previousMarkerSize = size;
            map.eachLayer((layer) => layer.resizeCamMarker?.());
          });
          const streetLayer = window.L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
            maxZoom: 19,
            attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
          });
          const satelliteLayer = window.L.tileLayer('https://basemap.nationalmap.gov/arcgis/rest/services/USGSImageryOnly/MapServer/tile/{z}/{y}/{x}', {
            maxNativeZoom: 16,
            maxZoom: 19,
            attribution: 'USGS The National Map'
          });
          const topoLayer = window.L.tileLayer('https://basemap.nationalmap.gov/arcgis/rest/services/USGSTopo/MapServer/tile/{z}/{y}/{x}', {
            maxNativeZoom: 16,
            maxZoom: 19,
            attribution: 'USGS The National Map'
          });
          const imageryTopoLayer = window.L.tileLayer('https://basemap.nationalmap.gov/arcgis/rest/services/USGSImageryTopo/MapServer/tile/{z}/{y}/{x}', {
            maxNativeZoom: 15,
            maxZoom: 19,
            attribution: 'USGS The National Map'
          });
          streetLayer.addTo(map);
          const layerControl = window.L.control.layers({
            Street: streetLayer,
            Satellite: satelliteLayer,
            Topographic: topoLayer,
            'Satellite + Labels': imageryTopoLayer
          }, null, { collapsed: true, position: 'topright' }).addTo(map);

          // Place a browser-geolocation button directly below Leaflet's zoom
          // buttons. Location access is requested only when the user clicks.
          const locationControl = window.L.control({ position: 'topleft' });
          locationControl.onAdd = () => {
            const container = document.createElement('div');
            container.className = 'leaflet-bar cam-map-location';
            const button = document.createElement('button');
            button.type = 'button';
            button.className = 'cam-map-location__button';
            button.textContent = '⌖';
            button.title = 'Center map on your location';
            button.setAttribute('aria-label', 'Center map on your location');
            container.append(button);
            window.L.DomEvent.disableClickPropagation(container);
            window.L.DomEvent.disableScrollPropagation(container);

            const reportLocation = (message) => {
              const tableStatus = status.textContent.replace(/ Location:.*$/, '');
              status.textContent = `${tableStatus} Location: ${message}`;
            };
            button.addEventListener('click', () => {
              if (!navigator.geolocation) {
                reportLocation('not supported by this browser.');
                return;
              }
              button.disabled = true;
              button.title = 'Finding your location…';
              reportLocation('finding…');
              navigator.geolocation.getCurrentPosition((position) => {
                const latlng = [position.coords.latitude, position.coords.longitude];
                if (userLocationLayer) userLocationLayer.clearLayers();
                else userLocationLayer = window.L.layerGroup().addTo(map);

                // The blue dot identifies the reported position; the lighter
                // circle communicates the browser's estimated accuracy.
                window.L.circle(latlng, {
                  radius: position.coords.accuracy,
                  color: '#1769aa',
                  fillColor: '#64b5f6',
                  fillOpacity: .14,
                  weight: 1
                }).addTo(userLocationLayer);
                const locationMarker = window.L.circleMarker(latlng, {
                  radius: (mapMarkerSize() - 2) / 2,
                  color: '#fff',
                  fillColor: '#1769aa',
                  fillOpacity: 1,
                  weight: 2
                });
                responsiveMapMarker(locationMarker, () => locationMarker.setRadius((mapMarkerSize() - 2) / 2));
                locationMarker.bindPopup('Your approximate location').addTo(userLocationLayer);
                map.setView(latlng, Math.max(map.getZoom(), 15), { animate: false });
                button.disabled = false;
                button.title = 'Center map on your location';
                reportLocation('found.');
              }, (error) => {
                const messages = {
                  1: 'permission was denied.',
                  2: 'could not be determined.',
                  3: 'request timed out.'
                };
                button.disabled = false;
                button.title = 'Center map on your location';
                reportLocation(messages[error.code] || 'could not be determined.');
              }, {
                enableHighAccuracy: true,
                timeout: 10000,
                maximumAge: 60000
              });
            });
            return container;
          };
          locationControl.addTo(map);

          // Load optional same-site GeoJSON overlays into a pane below the
          // table record markers. Each table decides whether an overlay is
          // initially checked through its showByDefault configuration.
          if (overlayConfigs.length) {
            map.createPane('camReferenceOverlay');
            map.getPane('camReferenceOverlay').style.zIndex = 350;
            overlayConfigs.forEach((overlayConfig) => {
              // A table may limit an overlay to selected GeoJSON feature
              // types. CAM Hubs uses this to toggle boundary lines alone.
              const featureTypes = Array.isArray(overlayConfig.featureTypes) ? overlayConfig.featureTypes : [];
              const overlayLayer = window.L.geoJSON(null, {
                pane: 'camReferenceOverlay',
                style: { color: '#356b44', weight: 2.5, opacity: .85 },
                filter: (feature) => !featureTypes.length || featureTypes.includes(feature.properties?.feature_type),
                // Hub centers use noninteractive black triangles with their
                // names directly below; record markers retain all popups.
                pointToLayer: (feature, latlng) => {
                  const label = feature.properties?.Name || 'Hub';
                  const marker = window.L.marker(latlng, {
                    pane: 'camReferenceOverlay',
                    interactive: false,
                    icon: createHubTriangleIcon(label)
                  });
                  return responsiveMapMarker(marker, () => marker.setIcon(createHubTriangleIcon(label)));
                }
              });
              fetch(overlayConfig.url, { credentials: 'same-origin' })
                .then((response) => response.ok ? response.json() : Promise.reject(new Error(`HTTP ${response.status}`)))
                .then((geoJson) => {
                  overlayLayer.addData(geoJson);
                  layerControl.addOverlay(overlayLayer, overlayConfig.label);
                  if (overlayConfig.showByDefault) {
                    defaultOverlayLayers.push(overlayLayer);
                    overlayLayer.addTo(map);
                  }
                })
                // A failed optional overlay must not prevent the record map.
                .catch(() => { console.warn(`Map overlay could not be loaded: ${overlayConfig.label}`); });
            });
          }

          // Let users switch thematic coloring without opening another map.
          if (hasThemeSelector) {
            const themeControl = window.L.control({ position: 'bottomleft' });
            themeControl.onAdd = () => {
              const container = document.createElement('div');
              container.className = 'cam-map-theme';
              container.setAttribute('role', 'radiogroup');
              container.setAttribute('aria-label', 'Color pins by');
              // A normal heading stays inside the panel; fieldset legends can
              // straddle the border differently across Safari and Chrome.
              const heading = document.createElement('strong');
              heading.textContent = 'Color pins by';
              container.append(heading);
              themeKeys.forEach((key) => {
                const label = document.createElement('label');
                const input = document.createElement('input');
                input.type = 'radio'; input.name = themeControlName; input.value = key;
                input.addEventListener('change', () => {
                  if (!input.checked) return;
                  activeThemeKey = key;
                  drawMap(currentRecords);
                });
                themeInputs.set(key, input);
                label.append(input, document.createTextNode(themes[key].label || key));
                container.append(label);
              });
              window.L.DomEvent.disableClickPropagation(container);
              return container;
            };
            themeControl.addTo(map);
          }

          // The legend contents change to match the active marker-color theme.
          if (hasLegend) {
            const legend = window.L.control({ position: 'bottomright' });
            legend.onAdd = () => {
              legendContainer = document.createElement('div');
              legendContainer.className = 'cam-map-legend';
              legendContainer.setAttribute('role', 'group');
              legendContainer.setAttribute('aria-label', 'Map legend');
              legendHeading = document.createElement('strong');
              legendList = document.createElement('ul');
              legendContainer.append(legendHeading, legendList);
              return legendContainer;
            };
            legend.addTo(map);
          }
          markers = window.L.layerGroup().addTo(map);
        }
      } catch (_) {
        status.textContent = 'The map could not be initialized.';
        showDialog(dialog);
        return;
      }

      // Every opening starts from the configured default (Tree Health for CAM Trees).
      currentRecords = records;
      activeThemeKey = defaultThemeKey;
      themeInputs.forEach((input, key) => { input.checked = key === activeThemeKey; });
      // Restore table-specific default overlays whenever a map is reopened.
      defaultOverlayLayers.forEach((overlayLayer) => overlayLayer.addTo(map));
      showDialog(dialog);
      drawMap(currentRecords);
    };
  }

  // Turn one data-cam-table section and its JSON configuration into a table.
  function initialise(root) {
    // Read the table-specific columns, filenames, and optional map settings.
    const configElement = root.querySelector('[data-cam-table-config]');
    let config;
    try { config = JSON.parse(configElement.textContent); }
    catch (_) { root.textContent = 'This table configuration could not be loaded.'; return; }

    const { columns, pageSize = 1000 } = config;
    const table = root.querySelector('[data-cam-table-table]');
    const head = table.tHead; const body = table.tBodies[0];
    const search = root.querySelector('[data-cam-table-search]');
    const summary = root.querySelector('[data-cam-table-summary]');
    const pagination = root.querySelector('[data-cam-table-pagination]');
    const printButton = root.querySelector('[data-cam-table-print]');
    const csvButton = root.querySelector('[data-cam-table-csv]');
    const mapButton = root.querySelector('[data-cam-table-map]');
    const columnsButton = root.querySelector('[data-cam-table-columns]');
    const keyInput = root.querySelector('[data-cam-table-key]');
    const keyGroup = root.querySelector('[data-cam-table-key-group]');
    const unlockButton = root.querySelector('[data-cam-table-unlock]');
    const keyStatus = root.querySelector('[data-cam-table-key-status]');
    const encryptedColumns = columns.filter((column) => column.encrypted).map((column) => column.key);
    if (encryptedColumns.length && (!keyInput || !unlockButton || !keyStatus)) {
      root.textContent = 'This protected table is not configured correctly.';
      return;
    }
    const filters = new Map();
    const openRecordDialog = createRecordDialog(columns, sortedRows, () => locked, config.recordLinks);
    const openMapDialog = mapButton ? createMapDialog(openRecordDialog, config.map) : null;
    let rows = []; let encryptedRows = []; let encryptionMetadata = null;
    let locked = encryptedColumns.length > 0;
    let currentPage = 1; let printing = false;
    // Column visibility affects the table, printing, global search, and CSV,
    // but records passed to maps and Record Details retain every field.
    const visibleColumnKeys = new Set(columns.map((column) => column.key));
    const visibleColumns = () => columns.filter((column) => visibleColumnKeys.has(column.key));
    // Each newly selected column becomes the primary key. Older selections stay
    // in order as tie-breakers, enabling secondary-first, primary-second sorting.
    const initialSortColumn = columns.find((column) => !column.encrypted && column.sortable !== false);
    let sortCriteria = initialSortColumn ? [{ key: initialSortColumn.key, direction: 'asc' }] : [];
    // A configured URL filter selects an exact ID until the visitor edits or clears
    // its text input, at which point normal substring matching resumes.
    const urlFilters = config.urlFilters || (config.urlFilter ? [config.urlFilter] : []);
    const queryParams = new URLSearchParams(window.location.search);
    const exactUrlValues = new Map(urlFilters.map(({ key, parameter }) => [key, queryParams.get(parameter)])
      .filter(([, value]) => normalise(value)));

    // Apply the global search and every active column filter simultaneously.
    function filteredRows() {
      const globalTerm = normalise(search.value);
      return rows.filter((row) => {
        if (globalTerm && !visibleColumns().some((column) => !(locked && column.encrypted)
          && normalise(displayValue(row, column)).includes(globalTerm))) return false;
        return [...filters].every(([key, filter]) => {
          const column = columns.find((item) => item.key === key);
          if (!visibleColumnKeys.has(key)) return true;
          if (locked && column.encrypted) return true;
          if (filter.matchesValue) return filter.matchesValue(displayValue(row, column));
          const filterValue = normalise(filter.value);
          const exactUrlValue = normalise(exactUrlValues.get(key));
          if (exactUrlValue && filterValue === exactUrlValue) {
            return normalise(displayValue(row, column)) === exactUrlValue;
          }
          return !filterValue || normalise(displayValue(row, column)).includes(filterValue);
        });
      });
    }

    // Sort a fresh filtered array without changing the original JSON records.
    function sortedRows() {
      const sorted = filteredRows();
      return sorted.sort((left, right) => {
        for (const criterion of sortCriteria) {
          const column = columns.find((item) => item.key === criterion.key);
          const comparison = compareRows(left, right, column, criterion.direction);
          if (comparison) return comparison;
        }
        return 0;
      });
    }

    // Redraw the visible page, record count, sort indicators, and pagination.
    function render() {
      const sorted = sortedRows();
      const pages = Math.max(1, Math.ceil(sorted.length / pageSize));
      currentPage = Math.min(currentPage, pages);
      const first = (currentPage - 1) * pageSize;
      const shown = printing ? sorted : sorted.slice(first, first + pageSize);

      body.replaceChildren();
      if (!shown.length) {
        const cell = document.createElement('td'); cell.colSpan = visibleColumns().length + 1; cell.className = 'cam-table__empty'; cell.textContent = 'No records match the current filters.';
        const row = document.createElement('tr'); row.append(cell); body.append(row);
      } else {
        shown.forEach((item) => {
          const row = document.createElement('tr');
          const actionCell = document.createElement('td');
          const viewButton = document.createElement('button');
          viewButton.type = 'button'; viewButton.className = 'cam-table__view-record'; viewButton.title = 'View Record'; viewButton.setAttribute('aria-label', 'View record details');
          const icon = document.createElement('span'); icon.setAttribute('aria-hidden', 'true'); icon.textContent = '👁';
          const label = document.createElement('span'); label.className = 'cam-table__view-label'; label.textContent = 'View Record';
          viewButton.append(icon, label); viewButton.addEventListener('click', () => openRecordDialog(item)); actionCell.append(viewButton); row.append(actionCell);
          visibleColumns().forEach((column) => {
            const cell = document.createElement('td'); cell.dataset.columnKey = column.key;
            if (column.encrypted) cell.classList.add(locked ? 'cam-table__encrypted--locked' : 'cam-table__encrypted--unlocked');
            appendValue(cell, item, column); row.append(cell);
          });
          body.append(row);
        });
      }
      summary.textContent = sorted.length ? `Showing ${first + 1}–${Math.min(first + pageSize, sorted.length)} of ${sorted.length} records` : '0 records';
      // Show every active sort key and its priority. aria-sort identifies only
      // the primary key, while the button label describes all tie-breakers.
      head.querySelectorAll('button[data-sort-key]').forEach((button) => {
        button.disabled = locked && encryptedColumns.includes(button.dataset.sortKey);
        const priority = sortCriteria.findIndex((criterion) => criterion.key === button.dataset.sortKey);
        if (priority < 0) {
          button.setAttribute('aria-sort', 'none');
          delete button.dataset.sortDirection;
          delete button.dataset.sortPriority;
          button.setAttribute('aria-label', `${button.textContent}: not sorted`);
          return;
        }
        const criterion = sortCriteria[priority];
        const direction = criterion.direction === 'asc' ? 'ascending' : 'descending';
        button.setAttribute('aria-sort', priority === 0 ? direction : 'other');
        button.dataset.sortDirection = direction;
        button.dataset.sortPriority = String(priority + 1);
        button.setAttribute('aria-label', `${button.textContent}: ${direction}, sort priority ${priority + 1}`);
      });
      pagination.replaceChildren();
      if (!printing && pages > 1) {
        const previous = document.createElement('button'); previous.type = 'button'; previous.textContent = 'Previous'; previous.disabled = currentPage === 1; previous.addEventListener('click', () => { currentPage -= 1; render(); });
        const label = document.createElement('p'); label.textContent = `Page ${currentPage} of ${pages}`;
        const next = document.createElement('button'); next.type = 'button'; next.textContent = 'Next'; next.disabled = currentPage === pages; next.addEventListener('click', () => { currentPage += 1; render(); });
        pagination.append(previous, label, next);
      }
    }

    // Changing a search, filter, or sort always returns the user to page one.
    function refreshFromFirstPage() { currentPage = 1; render(); }

    // Build headings and filters. Presentation-only columns such as generated
    // map links can opt out of sorting and filtering.
    const headerRow = document.createElement('tr');
    const actionHeader = document.createElement('th'); actionHeader.scope = 'col'; actionHeader.textContent = 'View Record'; headerRow.append(actionHeader);
    columns.forEach((column) => {
      const cell = document.createElement('th'); cell.scope = 'col'; cell.dataset.columnKey = column.key;
      if (column.encrypted) cell.classList.add(locked ? 'cam-table__encrypted--locked' : 'cam-table__encrypted--unlocked');
      if (column.sortable === false) {
        const label = document.createElement('span'); label.className = 'cam-table__column-label'; label.textContent = column.label; cell.append(label);
      } else {
        const button = document.createElement('button'); button.type = 'button'; button.textContent = column.label; button.dataset.sortKey = column.key;
        button.addEventListener('click', () => {
          const existing = sortCriteria.findIndex((criterion) => criterion.key === column.key);
          if (existing === 0) {
            // Clicking the primary heading again reverses only its direction.
            sortCriteria[0].direction = sortCriteria[0].direction === 'asc' ? 'desc' : 'asc';
          } else if (existing > 0) {
            // Promote an existing tie-breaker without discarding its direction.
            const [criterion] = sortCriteria.splice(existing, 1);
            sortCriteria.unshift(criterion);
          } else {
            // A newly clicked heading starts ascending and becomes the primary key.
            sortCriteria.unshift({ key: column.key, direction: 'asc' });
          }
          refreshFromFirstPage();
        });
        cell.append(button);
      }
      if (column.filter !== false) {
        const filter = createFilter(column, refreshFromFirstPage); filters.set(column.key, filter); cell.append(filter);
        const clearUrlFilter = () => {
          if (!exactUrlValues.delete(column.key)) return;
          const url = new URL(window.location.href);
          url.searchParams.delete(urlFilters.find(({ key }) => key === column.key).parameter);
          window.history.replaceState(window.history.state, '', url.href);
        };
        if (filter.selectExactValue) filter.onSelectionChange = clearUrlFilter;
        if (exactUrlValues.has(column.key) && filter.type === 'search') {
          filter.value = exactUrlValues.get(column.key);
          filter.addEventListener('input', () => {
            // Remove the initial external filter when the user takes control of it.
            clearUrlFilter();
            refreshFromFirstPage();
          }, { once: true });
        }
        if (column.encrypted && locked) filter.hidden = true;
      }
      headerRow.append(cell);
    });
    head.append(headerRow); search.addEventListener('input', refreshFromFirstPage);

    // Build an optional reusable column chooser. The action column and any
    // hideable:false data columns remain visible and explain why via disabled checks.
    if (columnsButton) {
      const dialog = document.createElement('dialog');
      dialog.className = 'cam-column-dialog';
      const title = document.createElement('h2'); title.textContent = 'Choose Columns';
      const intro = document.createElement('p'); intro.textContent = 'Select the columns to display, print, and export.';
      const choices = document.createElement('div'); choices.className = 'cam-column-dialog__choices';
      const actionChoice = document.createElement('label');
      const actionCheckbox = document.createElement('input');
      actionCheckbox.type = 'checkbox'; actionCheckbox.checked = true; actionCheckbox.disabled = true;
      actionChoice.append(actionCheckbox, document.createTextNode('View Record'));
      choices.append(actionChoice);
      const checkboxes = new Map();

      // Apply the same cleanup whether one checkbox or a footer shortcut hides a column.
      const setColumnVisibility = (column, visible) => {
        const checkbox = checkboxes.get(column.key);
        if (checkbox) checkbox.checked = visible;

        if (visible) {
          visibleColumnKeys.add(column.key);
        } else {
          visibleColumnKeys.delete(column.key);
          sortCriteria = sortCriteria.filter((criterion) => criterion.key !== column.key);
          const filter = filters.get(column.key);
          if (filter) {
            if (filter.open) filter.open = false;
            if (filter.resetSelections) filter.resetSelections();
            else filter.value = '';
          }
        }

        const heading = head.querySelector(`th[data-column-key="${CSS.escape(column.key)}"]`);
        if (heading) heading.hidden = !visible;
      };

      columns.forEach((column) => {
        const label = document.createElement('label');
        const checkbox = document.createElement('input');
        checkbox.type = 'checkbox'; checkbox.checked = true; checkbox.disabled = column.hideable === false;
        checkbox.addEventListener('change', () => {
          setColumnVisibility(column, checkbox.checked);
          refreshFromFirstPage();
        });
        label.append(checkbox, document.createTextNode(column.label));
        choices.append(label); checkboxes.set(column.key, checkbox);
      });
      const showAll = document.createElement('button');
      showAll.type = 'button'; showAll.textContent = 'Show All';
      showAll.addEventListener('click', () => {
        columns.forEach((column) => setColumnVisibility(column, true));
        refreshFromFirstPage();
      });
      const hideOptional = document.createElement('button');
      hideOptional.type = 'button'; hideOptional.textContent = 'Hide All';
      hideOptional.addEventListener('click', () => {
        columns
          .filter((column) => column.hideable !== false)
          .forEach((column) => setColumnVisibility(column, false));
        refreshFromFirstPage();
      });
      const close = document.createElement('button'); close.type = 'button'; close.textContent = 'Close';
      close.addEventListener('click', () => dialog.close());
      const footerActions = document.createElement('div'); footerActions.className = 'cam-column-dialog__footer-actions'; footerActions.append(showAll, hideOptional);
      const footer = document.createElement('div'); footer.className = 'cam-column-dialog__footer'; footer.append(footerActions, close);
      dialog.append(title, intro, choices, footer); document.body.append(dialog);
      columnsButton.addEventListener('click', () => { showDialog(dialog); close.focus({ preventScroll: true }); });
      dialog.addEventListener('click', (event) => { if (event.target === dialog) dialog.close(); });
    }

    // Map, CSV, and print actions all operate on the current filtered records.
    if (mapButton) mapButton.addEventListener('click', () => openMapDialog(filteredRows()));
    if (csvButton) csvButton.addEventListener('click', () => {
      // Locked columns are omitted altogether, never exported as ciphertext.
      const csvColumns = visibleColumns().filter((column) => column.includeInCsv !== false && !(locked && column.encrypted));
      downloadCsv(sortedRows(), csvColumns, config.csvFilename || 'table.csv');
    });
    if (encryptedColumns.length && keyInput && unlockButton && keyStatus) {
      unlockButton.addEventListener('click', async () => {
        if (!locked) {
          openRecordDialog.clear();
          rows = encryptedRows;
          locked = true;
          search.value = '';
          sortCriteria = sortCriteria.filter((criterion) => !encryptedColumns.includes(criterion.key));
          columns.forEach((column) => {
            if (column.encrypted) {
              const filter = filters.get(column.key);
              if (filter) {
                filter.hidden = true;
                if (filter.resetSelections) filter.resetSelections();
                if (filter.populateOptions) filter.populateOptions([]);
                else filter.value = '';
              }
            }
          });
          head.querySelectorAll('th').forEach((cell, index) => {
            cell.classList.toggle('cam-table__encrypted--locked', Boolean(columns[index - 1]?.encrypted));
            cell.classList.remove('cam-table__encrypted--unlocked');
          });
          if (keyGroup) keyGroup.hidden = false;
          unlockButton.textContent = 'Unlock sensitive data';
          keyStatus.textContent = 'Sensitive data is locked.';
          refreshFromFirstPage();
          return;
        }
        const passphrase = keyInput.value;
        keyInput.value = '';
        if (!passphrase) { keyStatus.textContent = 'Enter the decryption key first.'; return; }
        unlockButton.disabled = true;
        keyStatus.textContent = 'Unlocking sensitive data…';
        try {
          const decrypted = await decryptRecords(encryptedRows, encryptionMetadata, passphrase);
          rows = decrypted;
          locked = false;
          columns.forEach((column) => {
            if (column.encrypted) {
              const filter = filters.get(column.key);
              if (filter) { filter.hidden = false; if (filter.populateOptions) filter.populateOptions(rows); }
            }
          });
          head.querySelectorAll('th').forEach((cell, index) => {
            cell.classList.remove('cam-table__encrypted--locked');
            cell.classList.toggle('cam-table__encrypted--unlocked', Boolean(columns[index - 1]?.encrypted));
          });
          if (keyGroup) keyGroup.hidden = true;
          unlockButton.textContent = 'Lock sensitive data';
          keyStatus.textContent = 'Sensitive data is unlocked for this page only.';
          refreshFromFirstPage();
        } catch (_) {
          keyStatus.textContent = 'Unable to unlock data—check the key.';
        } finally {
          unlockButton.disabled = false;
        }
      });
      keyInput.addEventListener('keydown', (event) => {
        if (event.key === 'Enter') { event.preventDefault(); unlockButton.click(); }
      });
    }
    if (printButton) {
      printButton.addEventListener('click', () => {
        printing = true;
        render();
        // Keep this synchronous with the click: some browsers block print
        // dialogs that are opened after an animation frame or timeout.
        window.print();
      });
      window.addEventListener('afterprint', () => {
        if (printing) { printing = false; render(); }
      });
    }

    // Fetch only the public static JSON file; the browser never contacts Neon.
    fetch(root.dataset.source, { credentials: 'same-origin' })
      .then((response) => response.ok ? response.json() : Promise.reject(new Error(`HTTP ${response.status}`)))
      .then((payload) => {
        const records = Array.isArray(payload) ? payload : payload.records;
        if (encryptedColumns.length) {
          const metadata = payload.encryption;
          if (!metadata || !Array.isArray(metadata.columns)
            || metadata.columns.length !== encryptedColumns.length
            || !encryptedColumns.every((key) => metadata.columns.includes(key))
            || !Array.isArray(records)
            || !records.every((record) => encryptedColumns.every((key) => {
              const field = record[key];
              return field === null || (field && typeof field === 'object'
                && typeof field.nonce === 'string' && typeof field.ciphertext === 'string');
            }))) {
            throw new Error('Encrypted column configuration mismatch');
          }
          encryptionMetadata = metadata;
          encryptedRows = records;
          rows = encryptedRows;
          if (keyStatus) keyStatus.textContent = 'Sensitive data is locked.';
          if (unlockButton) unlockButton.disabled = false;
        } else rows = Array.isArray(records) ? records : [];
        // Multi-select options come from the complete JSON dataset.
        filters.forEach((filter, key) => {
          if (filter.populateOptions && !(locked && encryptedColumns.includes(key))) filter.populateOptions(rows);
          if (filter.selectExactValue && exactUrlValues.has(key)) filter.selectExactValue(exactUrlValues.get(key));
        });
        render();
      })
      .catch(() => { summary.textContent = 'The table data is temporarily unavailable.'; });
  }

  // A page may contain one or more independently configured public tables.
  document.querySelectorAll('[data-cam-table]').forEach(initialise);
})();
