-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34160055, "Master of the Flaming Dragonswords", function(c)
  c:ignition{
    range = { "monster" },
    description = "When a monster is Normal Summoned to your side of the field, except \"Master of the Flaming Dragonswords\": You can increase that monster's Level by 1, and this card gains 300 ATK until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
