-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71652522, "Battle Teleportation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate if you control only 1 face-up Psychic-Type monster, and select that monster. It can attack your opponent directly this turn. At the end of the Battle Phase, give control of that monster to your opponent.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "direct_attack", dur = "end_turn" })
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "opponent" })
    end,
  }
end)
