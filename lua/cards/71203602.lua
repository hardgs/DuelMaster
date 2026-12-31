-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71203602, "Evigishki Levianima", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    mandatory = true,
    description = "When this card declares an attack: Draw 1 card, and if you do, reveal it, then if it was a \"Gishki\" monster, look at 1 random card in your opponent's hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
