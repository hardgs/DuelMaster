-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19578592, "Axe of Fools", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster gains 1000 ATK, also its effects are negated.",
    stat = { atk = 1000 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase: Inflict 500 damage to the controller of the equipped monster.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
