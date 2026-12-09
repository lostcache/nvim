-- Drop cached modules so :colorscheme reloads pick up edits.
package.loaded["gruber_darker"] = nil
package.loaded["gruber_darker.palette"] = nil
require("gruber_darker").load()
