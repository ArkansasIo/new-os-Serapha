# CPMX Logic And Sublogic

## Boot Logic

1. BIOS initializes console and disk.
2. CPMX initializes errors, memory, processes, devices, configs, events, tasks,
   TTY, and services.
3. Shell opens the main menu.

## Service Logic

Each service has:

- an `INIT` function
- user-facing command functions
- permission checks when needed
- config file defaults
- documentation

## UI Logic

1. Controller maps hotkeys to commands or screens.
2. Layout defines fields, menus, grids, and status text.
3. GUI manager draws screen, menu, status, dialog, and widgets.
4. Event reader returns key events.

## Data Logic

1. Database commands dispatch by first command character.
2. Tables use fixed records.
3. Indexes are reserved for small key tables.
4. Spreadsheet cells use fixed cell records and formula placeholders.
