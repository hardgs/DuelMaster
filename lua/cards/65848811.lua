-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65848811, "Heroic Challenger - Assault Halberd", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls a monster and you control no monsters, you can Special Summon this card (from your hand).",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props = { "piercing" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    description = "When this card inflicts battle damage to your opponent: You can add 1 \"Heroic\" card from your Deck to your hand.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "heroic" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
