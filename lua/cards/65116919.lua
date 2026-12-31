-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65116919, "Ghostrick Spunkie", function(c)
  c:quick{
    range = { "monster", "hand" },
    speed = 3,
    description = "When your opponent activates a monster effect on the field (Quick Effect): You can Special Summon this card from your hand in face-down Defense Position, and if you do, place 1 \"Ghostrick\" Field Spell or \"Ghostrick\" Continuous Trap from your hand or Deck face-up on your field, then if your opponent ",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can change this card to face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
