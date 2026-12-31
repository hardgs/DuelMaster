-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4230620, "Psi-Station", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When a Psychic-Type monster is Normal Summoned: You can pay 500 LP; increase its Level by 1 and ATK by 300. (This remains even if this card leaves the field.)",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
