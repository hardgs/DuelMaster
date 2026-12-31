-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40101111, "Ultimate Axon Kicker", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard, you gain Life Points equal to the destroyed monster's ATK.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
