-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7622360, "Matador Archfiend", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Ritual Summoned: You can add 2 \"Archfiend\" cards from your Deck to your hand, except \"Matador Archfiend\", also this card cannot attack for the rest of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "archfiend" } }, n = { min = 2, max = 2 } }, reveal = true })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, also you take no battle damage from battles involving this card.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "After damage calculation, if this card battled a monster: Destroy that monster, and if you do, inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
