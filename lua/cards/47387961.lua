-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47387961, "Number 8: Heraldic King Genom-Heritage", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 face-up Xyz Monster your opponent controls; this card's name and original ATK become that monster's name and current ATK, and this card's effect becomes that monster's original effect, then that monster's ATK becomes 0 and its effects are negated.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isXyz = true, faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", value = 0 })
    end,
  }
end)
