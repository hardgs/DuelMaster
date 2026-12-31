-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12021072, "Child's Play", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time your opponent Summons a monster(s), gain 300 LP. Your monsters cannot be destroyed by battle while you have 10,000 or more LP.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
