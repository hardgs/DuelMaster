-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72932673, "Abyss-scale of the Mizuchi", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Abyss-scale of the Mizuchi",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "mermail" }, kind = "monster" } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a \"Mermail\" monster. It gains 800 ATK. When a Spell effect that was activated on your opponent's side of the field resolves, negate that effect, then send this card to the Graveyard.",
    stat = { atk = 800 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
