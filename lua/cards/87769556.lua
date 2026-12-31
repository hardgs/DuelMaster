-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87769556, "Magician's Right Hand", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Negate the effect of your opponent's first Spell Card or effect that resolves each turn while you control a Spellcaster monster, and if you do, or if it did not have an effect, destroy that card.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { race = "Spellcaster", kind = "spell" }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
