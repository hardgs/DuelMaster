-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47863787, "Artifact Labrys", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Set this card from your hand to your Spell & Trap Zone as a Spell Card.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "When an \"Artifact\" card(s) is destroyed and sent to your Graveyard (except during the Damage Step): You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
