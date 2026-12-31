-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16255442, "Beckoning Light", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Discard your entire hand, then for each card you discarded to the GY by this effect, add 1 LIGHT monster from your GY to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
