# DatePicker

A date field you can type into, with a calendar that opens under it. Use it for any single date: a date of birth, an expiry, a renewal.

- **Type or pick.** The field takes typed dates in any common form ("12 Mar 1994", "1994-03-12", "12/03/1994" in the reader's day and month order) and always shows the date with the month spelled out, so day and month never get mixed up. A date it cannot read marks the field and says what to type.
- **Jump, don't scroll.** The month and year in the calendar's header open a month grid, and from there a grid of twelve years. Set `startView="year"` for birth dates, so the calendar opens on years.
- **One highlight.** The chosen day is filled with `--primary`; today has a small `--accent` dot. Days outside `min` and `max` are dimmed and cannot be chosen, and the arrows stop at the limits.
- **Keyboard.** ↓ in the field opens the calendar. Arrows move by day or week, Page Up and Page Down by month (with Shift, by year), Home and End to the week's ends, Enter picks, Esc steps back a view and then closes. The week starts on the reader's locale's first day.
- **Values are plain dates.** `value` and `onChange` use `"YYYY-MM-DD"` strings (`""` for none), so no time zone ever moves a date.
- The calendar is portaled to `document.body` and placed above the field when there is no room below, so dialogs and scrolling panes never clip it.

Props: `value`, `defaultValue`, `onChange(value)`, `min`, `max`, `startView` (`day`, `month`, `year`), `placeholder`, `label`, `hint`, `id`, `size` (`sm`, `md`), `disabled`, `className`.
