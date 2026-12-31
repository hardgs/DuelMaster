-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64193046, "Superheavy Samurai Brave Masurawo", function(c)
  c:ignition{
    range = { "monster" },
    description = "If a \"Superheavy Samurai\" monster(s) you control would be destroyed by battle or card effect, you can destroy 1 \"Superheavy Samurai\" card you control instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "superheavy samurai" } }, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if your opponent activates a Spell/Trap Card or effect (except during the Damage Step): You can draw until you have 3 cards in your hand.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isSpell() end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
