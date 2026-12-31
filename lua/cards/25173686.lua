-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25173686, "Straight Flush", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when all of your opponent's Spell & Trap Card Zones are occupied. Destroy all cards in your opponent's Spell & Trap Card Zones.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
