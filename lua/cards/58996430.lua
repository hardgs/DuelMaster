-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58996430, "Wulf, Lightsworn Beast", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Normal Summoned/Set. Must be Special Summoned by a card effect. If this card is sent from your Deck to the GY: Special Summon it.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
