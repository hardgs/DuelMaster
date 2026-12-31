-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96857854, "Diamond Duston", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a card(s) on the field is destroyed by battle or card effect: Special Summon \"Duston\" monsters from your Deck to anywhere on the field, equal to the number of those destroyed cards.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "duston" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "If this card is in your Graveyard: You can banish 1 \"Duston\" monster from your Graveyard; Special Summon this card in Defense Position as a Normal Monster (Fiend-Type/DARK/Level 1/ATK 0/DEF 1000) to your opponent's field. (This card is NOT treated as a Trap Card.) This effect can only be used once w",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "duston" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
end)
