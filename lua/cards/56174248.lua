-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56174248, "Prophecy Destroyer", function(c)
  c:ignition{
    range = { "grave" },
    description = "If this card is in your Graveyard: You can banish 3 \"Spellbook\" Spell Cards from your Graveyard; Special Summon this card from your Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 3, filter = { names = { "spellbook" }, kind = "spell" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
