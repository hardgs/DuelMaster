-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31563350, "Zubaba General", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn: You can detach 1 Xyz Material from this card; equip 1 Warrior-Type monster from your hand to this card. This card gains ATK equal to the combined ATK of the monsters equipped to it by this effect.",
    operation = function(g)
      kit.op(g, { op = "statPer", sel = { t = "self", n = { min = 1, max = 99, all = true } }, source = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" } }, key = "atk", dur = "end_turn" })
    end,
  }
end)
