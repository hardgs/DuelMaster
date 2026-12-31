-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14464864, "Gleipnir, the Fetters of Fenrir", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Add 1 \"Nordic\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "nordic" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
