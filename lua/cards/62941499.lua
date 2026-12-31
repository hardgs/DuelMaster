-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62941499, "Springans Ship - Exblowrer", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can choose 1 of your opponent's Monster Zones or Spell & Trap Zones; detach any number of materials from this card, and if you do, destroy the same number of cards your opponent controls in that chosen zone and its adjacent Monster Zones and/or Spell & Trap Zones.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's Main or Battle Phase (Quick Effect): You can banish this card until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
