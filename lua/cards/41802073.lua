-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41802073, "Vaylantz Voltage Viscount", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Special Summon this card to your Main Monster Zone in its same column, also you cannot Special Summon non-\"Vaylantz\" monsters for the rest of this turn, except from the Extra Deck.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if you control this Special Summoned card: You can place 1 face-up \"Vaylantz\" Pendulum Monster from your Extra Deck, face-up in your Spell & Trap Zone as a Continuous Spell.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "placeSpell", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "vaylantz" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
