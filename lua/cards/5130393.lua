-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5130393, "Millennium Seeker", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When you take 1000 or more battle or effect damage: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "ATK; your opponent can choose 1 monster from their Deck, except a monster with ?",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
