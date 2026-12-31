-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52945066, "Marincess Wave", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you control a \"Marincess\" Link Monster: Target 1 face-up monster your opponent controls; negate that face-up monster's effects until the end of this turn, then, if you control a Link-2 or higher \"Marincess\" monster, all face-up monsters you currently control are unaffected by your opponent's card",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
