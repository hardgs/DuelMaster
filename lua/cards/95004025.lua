-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95004025, "Majesty Maiden, the True Dracocaster", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a card or effect while you control this Tribute Summoned monster (Quick Effect): You can add 1 \"True Draco\" or \"True King\" monster from your Deck to your hand.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = { "deck", "hand" }, filter = { names = { "true draco", "true king" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
