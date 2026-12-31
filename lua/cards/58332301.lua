-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58332301, "Evil HERO Dark Gaia", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    description = "When this card declares an attack: You can change all Defense Position monsters your opponent controls to face-up Attack Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
