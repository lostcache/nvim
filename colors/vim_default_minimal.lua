-- Drop cached modules so :colorscheme reloads pick up edits.
package.loaded["vim_default_minimal"] = nil
package.loaded["vim_default_minimal.palette"] = nil
require("vim_default_minimal").load()
