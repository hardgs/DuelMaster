-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93655221, "Shield Handler", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    description = "When a card or effect is activated that would destroy a monster on the field (except during the Damage Step): Target 1 Link Monster on each field; negate the effects of your opponent's targeted monster, and if you do, equip this card to your targeted monster. The equipped monster cannot be destroyed",
    condition = function(g) return (g.chainLink ~= nil) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "monster", who = "both", filter = { kind = "monster", isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
