-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30802207, "Exosister Carpedivem", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Neither player can target \"Exosister\" monsters you control with effects of monsters that were Special Summoned from the GY. If you Xyz Summon an \"Exosister\" monster: You can declare 1 card name; negate the activated effects and effects on the field of cards with that original name, until the end of ",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
