-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45877457, "Magikey Mechmortar - Garesglasser", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    description = "When your opponent activates an effect of a monster with the same Attribute as a monster in your GY, if at least 2 Attributes of monsters were used for this card's Ritual Summon (Quick Effect): You can negate the activation, and if you do, destroy that card.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this Ritual Summoned card is sent to the GY: You can add 1 \"Magikey\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "magikey" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
