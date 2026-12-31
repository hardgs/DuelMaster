-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19963185, "Advanced Crystal Beast Amethyst Cat", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "If \"Advanced Dark\" is not in a Field Zone, send this monster to the GY. Your \"Advanced Crystal Beast\" monsters can attack directly, but when they do so using this effect, the battle damage inflicted to your opponent is halved. If this face-up card is destroyed in a Monster Zone, you can place it fac",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "placeSpell", sel = { t = "search", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
