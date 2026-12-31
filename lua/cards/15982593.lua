-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15982593, "Centur-Ion Legatia", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your monsters with 2000 or less ATK cannot be destroyed by battle.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", atkMax = 2000 }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can draw 1 card, then you can destroy the monster your opponent controls with the highest ATK (your choice, if tied).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
