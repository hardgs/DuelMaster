-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14677495, "Tanngnjostr of the Nordic Beasts", function(c)
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "battle_destroyed",
    description = "When a monster you control is destroyed by battle and sent to your GY: You can Special Summon this card from your hand.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ kind = "monster" }, g.event.card, g)) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when this Defense Position card on the field is changed to face-up Attack Position: You can Special Summon 1 \"Nordic Beast\" monster from your Deck in Defense Position, except \"Tanngnjostr of the Nordic Beasts\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "nordic beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
