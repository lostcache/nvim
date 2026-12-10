-- Drop cached modules so :colorscheme reloads pick up edits.
package.loaded["gruvbox_minimal"] = nil
package.loaded["gruvbox_minimal.palette"] = nil
require("gruvbox_minimal").load()
