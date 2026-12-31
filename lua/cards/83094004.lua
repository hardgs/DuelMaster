-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83094004, "Aeropixthree", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can target 1 face-up monster your opponent controls in this card's column; move this card you control to another of your Main Monster Zones, and if you do, move that opponent's monster to their Main Monster Zone in this card's column, then place 1 Burnup Counter on ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Burnup", n = 1, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "(Monsters with Burnup Counters lose 200 ATK/DEF for each Burnup Counter on it.)",
    stat = { atk = -200, def = -200 },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
end)
