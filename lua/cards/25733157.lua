-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25733157, "Sky Striker Mecha - Eagle Booster", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you control no monsters in your Main Monster Zone: Target 1 face-up monster on the field; that target is unaffected by card effects this turn, except its own, and if you have 3 or more Spells in your GY, it cannot be destroyed by battle this turn.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
