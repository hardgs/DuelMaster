-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44968687, "The Legendary Fisherman III", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned: You can banish all monsters your opponent controls, also this card cannot attack this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle or card effects, also unaffected by Spell/Trap effects.",
    props = { "indestructible_battle" },
  }
end)
