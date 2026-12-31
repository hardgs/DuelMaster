-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37534148, "Ribbon of Rebirth", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During the End Phase, if the equipped monster was destroyed by battle and sent to the Graveyard this turn: Special Summon it from the Graveyard to your side of the field.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
