-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82458280, "Magic Hole Golem", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can select 1 face-up monster you control. Its ATK is halved until the End Phase, and it can attack your opponent directly this turn. During the turn you activate this effect, only the selected monster can attack.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "direct_attack", dur = "end_turn" })
    end,
  }
end)
