-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11458071, "Sky Scourge Enrise", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card cannot be Normal Summoned or Set. This card cannot be Special Summoned except by removing from play 3 LIGHT Fairy-Type monsters and 1 DARK Fiend monster in your Graveyard. Once per turn, you can remove from play 1 face-up monster on the field. If you activate this effect, this card cannot ",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
