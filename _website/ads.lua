-- Advertising, an experiment: one ad on each page of the journal (its days, months and years): the one Colette chose
-- when drafting the page, or else the one chosen from what the page itself links to. The entries hold no advertising: it is added here, from _website/ads.yml, when the website is
-- made, and taken out of the feed by _website/ads-feed.lua. No script from elsewhere, no cookie, nothing about the reader. To stop it, set `mode: none` in ads.yml; to
-- remove it, see "Advertising" in the README.

local function settings(root)
  local file = io.open(root .. "/_website/ads.yml", "rb")
  if not file then return nil end
  local text = file:read("a")
  file:close()
  -- Pandoc reads YAML as the metadata of a document.
  return pandoc.read("---\n" .. text .. "\n---\n", "markdown").meta
end

local function text(value) return value and pandoc.utils.stringify(value) or "" end

local function escape(value)
  return (value:gsub("[&<>\"]", { ["&"] = "&amp;", ["<"] = "&lt;", [">"] = "&gt;", ['"'] = "&quot;" }))
end

-- How many links of the page lead to each repository, by its name.
local function repositories(doc)
  local counts = {}
  doc:walk({
    Link = function(link)
      local name = link.target:match("^https?://github%.com/[^/]+/([^/#?]+)")
      if name then counts[name] = (counts[name] or 0) + 1 end
    end
  })
  return counts
end

-- The ad whose repositories the page links to most; the first one without repositories otherwise.
local function choose(ads, counts)
  local best, score, fallback = nil, 0, nil
  for _, ad in ipairs(ads) do
    if ad.repos then
      local sum = 0
      for _, repo in ipairs(ad.repos) do sum = sum + (counts[text(repo)] or 0) end
      if sum > score then best, score = ad, sum end
    elseif not fallback then
      fallback = ad
    end
  end
  return best or fallback
end

-- The ad that Colette chose when drafting the page, under `pages` in ads.yml: by day, "2026-12-16", or month, "2026-12".
local function chosen(config, here)
  local key = here:match("^%d%d%d%d/%d%d/(%d%d%d%d%-%d%d%-%d%d)%.q?md$")
  local year, month = here:match("^(%d%d%d%d)/(%d%d)/index%.q?md$")
  key = key or (year and year .. "-" .. month)
  local id = key and config.pages and config.pages[key]
  if not id then return nil end
  for _, ad in ipairs(config.ads) do
    if text(ad.id) == text(id) then return ad end
  end
  return nil
end

-- A div, not an aside: Quarto folds the table of contents of a page that has an aside.
local function html(ad, up)
  return string.format([[<div id="journal-ad" class="journal-ad" role="complementary" aria-label="Advertisement">
<div class="journal-ad-label"><span>Ad · tada.science</span><a href="%sadvertising.html">Why ads?</a></div>
<a class="journal-ad-body" href="%s"><strong>%s</strong> <span>%s</span> <span class="journal-ad-action">%s →</span></a>
<a class="journal-ad-yours" href="https://github.com/sponsors/tadascience">Your ad here?</a>
</div>
<script>
(() => {
  const ad = document.getElementById("journal-ad");
  const margin = document.getElementById("quarto-margin-sidebar");
  const home = ad.parentNode, after = ad.nextSibling;
  // Below the calendar when it is beside the text; at the end of the text otherwise.
  const place = () => {
    if (!margin || getComputedStyle(margin).display === "none") return home.insertBefore(ad, after);
    const calendar = document.getElementById("journal-calendar");
    calendar && calendar.parentNode === margin ? calendar.after(ad) : margin.prepend(ad);
  };
  addEventListener("DOMContentLoaded", place);
  addEventListener("resize", place);
})();
</script>]], up, escape(text(ad.link)), escape(text(ad.title)), escape(text(ad.text)), escape(text(ad.action)))
end

function Pandoc(doc)
  local root = quarto.project.directory
  if not root then return nil end
  local here = pandoc.path.make_relative(quarto.doc.input_file, root):gsub("\\", "/")
  -- The pages of the journal, not its first page nor the page about advertising.
  if not here:match("^%d%d%d%d/") then return nil end
  local config = settings(root)
  if not config or text(config.mode) ~= "house" or not config.ads then return nil end
  local ad = chosen(config, here) or choose(config.ads, repositories(doc))
  if not ad then return nil end
  local _, depth = here:gsub("/", "")
  doc.blocks:insert(pandoc.RawBlock("html", html(ad, string.rep("../", depth))))
  return doc
end
