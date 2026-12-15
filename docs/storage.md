# Browser storage

| Property | Behavior |
| --- | --- |
| API | `localStorage` |
| Key | `data` |
| Value | Serialized list items containing task text, checked state and the remove control |
| Scope | Browser profile and origin, including scheme, host and port |
| Retention | Browser settings and site data policy determine availability |

The restore logic reads the existing list representation. It recognizes top-level list items, the lowercase `checked` class and the final remove marker. Any formatting that earlier builds interpreted as markup is recovered as text. The next mutation saves normalized task rows. Deleted tasks are removed from storage on the next save.

The page uses native buttons in the interactive list but continues saving the previous serialized list format. Older checked rows remain readable. If access is blocked on the initial read, the list is usable only for that tab and leaves any existing saved value alone. If a write fails, the view stays usable and shows a warning; a later successful mutation clears the warning. Neither case is an export or sync mechanism.
