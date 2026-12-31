-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56003780, "Salamangreat Jack Jaguar", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage.",
    props = { "piercing" },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Salamangreat\" Link Monster, while this card is in your GY: You can target 1 \"Salamangreat\" monster in your GY, except \"Salamangreat Jack Jaguar\"; shuffle that target into the Deck, and if you do, Special Summon this card to your zone your \"Salamangreat\" Link Monster points to.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "salamangreat" }, kind = "monster", isLink = true } }, g) > 0 and g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "salamangreat", "salamangreat jack jaguar" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
