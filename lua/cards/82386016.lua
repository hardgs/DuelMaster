-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82386016, "The Big Cattle Drive", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control a Beast, Beast-Warrior, or Winged Beast-Type monster: Draw 1 card for each of those Monster Types you control. You cannot activate other Spell/Trap Cards or effects during the turn you activate this card.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { race = "Beast", kind = "monster" } }, g) > 0 end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
