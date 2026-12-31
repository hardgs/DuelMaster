-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23274061, "Wattsquirrel", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack twice during each Battle Phase.",
    props = { "attack_twice" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    mandatory = true,
    description = "If this card battles, negate the effects of the monster it battled, after damage calculation (including in the Graveyard).",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
