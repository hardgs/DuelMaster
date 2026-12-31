-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90743290, "Hermit of Prophecy", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Each time a \"Spellbook\" Spell Card is activated, increase this card's Level by 2 and ATK by 300.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 2, dur = "end_turn" })
    end,
  }
end)
