-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61538782, "Truckroid", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard: Equip the destroyed monster to this card. This card gains ATK equal to the combined ATK of the monsters equipped to it by this effect.",
    operation = function(g)
      kit.op(g, { op = "statPer", sel = { t = "self", n = { min = 1, max = 99, all = true } }, source = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" } }, key = "atk", dur = "end_turn" })
    end,
  }
end)
