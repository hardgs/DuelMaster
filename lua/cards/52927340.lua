-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52927340, "Altergeist Kunquery", function(c)
  c:trigger{
    range = { "hand" },
    speed = 1,
    event = "attack_declared",
    description = "When an opponent's monster declares an attack, if you control an \"Altergeist\" card: You can Special Summon this card from your hand, and if you do, negate that attack.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can target 1 face-up card your opponent controls; negate the effects of that card while it and this monster are face-up on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
