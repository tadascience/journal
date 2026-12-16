-- After rendering: take the ad out of the feed. The feed has the text of the entries, and advertising is for the
-- website only (_website/ads.lua): the ad and its script, from `<div id="journal-ad"` to the end of the script.

local path = (os.getenv("QUARTO_PROJECT_OUTPUT_DIR") or "_site") .. "/index.xml"
local file = io.open(path, "rb")
if not file then return end
local feed = file:read("a")
file:close()

feed = feed:gsub('<div id="journal%-ad".-</script>\n?', "")

file = assert(io.open(path, "wb"))
file:write(feed)
file:close()
