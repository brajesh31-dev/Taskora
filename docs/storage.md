# Browser storage

| Property | Behavior |
| --- | --- |
| API | `localStorage` |
| Key | `data` |
| Value | Serialized list items containing task text, checked state and the remove control |
| Scope | Browser profile and origin, including scheme, host and port |
| Retention | Browser settings and site data policy determine availability |

The restore logic reads the existing list representation. It recognizes top-level list items, the lowercase `checked` class and the final remove marker. Any formatting that earlier builds interpreted as markup is recovered as text. The next mutation saves normalized task rows. Deleted tasks are removed from storage on the next save.
