-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61068510, "Tornado", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only when there are 3 or more cards in your opponent's Spell & Trap Card Zone. Destroy 1 card in your opponent's Spell & Trap Card Zone.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
