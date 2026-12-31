-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1833916, "Heroic Challenger - Thousand Blades", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if this card is in Attack Position: You can discard 1 \"Heroic\" card; you cannot Special Summon monsters for the rest of this turn, except \"Heroic\" monsters, also Special Summon 1 \"Heroic\" monster from your Deck, and if you do, change this card to Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "heroic" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When you take damage while this card is in your Graveyard: You can Special Summon this card in Attack Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
