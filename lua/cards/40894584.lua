-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40894584, "Jigabyte", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a Spellcaster-Type monster, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle or card effect and sent to the Graveyard: You can Special Summon 1 monster with 1500 ATK and 200 DEF from your Deck, except \"Jigabyte\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", atk = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
