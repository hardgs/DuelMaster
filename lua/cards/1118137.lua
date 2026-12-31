-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1118137, "Power of the Guardians", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If an attack is declared involving the equipped monster: Place 1 Spell Counter on this card. The equipped monster gains 500 ATK/DEF for each Spell Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
