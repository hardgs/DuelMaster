-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81839663, "Viser Des Shock, Tormentor of the Sun God", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "hand" },
    description = "If a monster(s) is sent to your opponent's GY and you control a \"Sun God\" card, even during the Damage Step: You can Special Summon this card from your hand, and if you do, return 1 other card on the field to the hand/Extra Deck, and if you do that, inflict 800 damage to your opponent.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "sun god" }, kind = "monster" } }, g) > 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "During the End Phase, if \"The Immortal Sun God\" was sent to your GY this turn: You can add this card from your GY to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
