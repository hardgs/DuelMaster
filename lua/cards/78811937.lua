-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78811937, "Creeping Darkness", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Banish 2 DARK monsters from your GY; add 1 Level 4 DARK monster from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 2, filter = { attribute = "DARK", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "DARK", kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
