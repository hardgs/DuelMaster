-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93729065, "Starving Venemy Dragon", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All monsters on the field, except DARK Dragon monsters, lose 200 ATK for each Venemy Counter on the field.",
    stat = { atk = -200 },
    appliesTo = function(g, t) return kit.matches({ race = "Dragon", attribute = "DARK", kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "1 DARK monster + 1 Pendulum Monster\nYou can target 1 face-up monster your opponent controls; until the End Phase, this card's name becomes that monster's original name and replace this effect with that monster's original effects, then, that monster loses 500 ATK/DEF, its effects are negated, also in",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
