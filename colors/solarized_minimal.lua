-- Drop cached modules so :colorscheme reloads pick up edits.
package.loaded["solarized_minimal"] = nil
package.loaded["solarized_minimal.palette"] = nil
require("solarized_minimal").load()
