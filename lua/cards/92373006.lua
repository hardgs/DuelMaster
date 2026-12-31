-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92373006, "Test Tiger", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a face-up \"Gladiator Beast\" monster, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card to target 1 face-up \"Gladiator Beast\" monster you control; shuffle that target into the Deck, then Special Summon 1 \"Gladiator Beast\" from your Deck, and treat it as if it was Special Summoned by the effect of a \"Gladiator Beast\" monster.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
