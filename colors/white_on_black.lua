-- Drop cached modules so :colorscheme reloads pick up edits.
package.loaded["white_on_black"] = nil
package.loaded["white_on_black.palette"] = nil
require("white_on_black").load()
