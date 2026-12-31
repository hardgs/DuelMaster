-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74689476, "Rilliona, the Wondrous Magistus Witch Wardrobe", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "2 Level 4 Spellcaster monsters with different Attributes\nYou can detach 1 material from this card; Special Summon 1 \"Magistus\" monster from your Deck, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except \"Magistus\" monsters.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "magistus" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While this card is equipped to a monster: You can target 1 Effect Monster your opponent controls; negate its effects until the end of this turn.",
    condition = function(g) return g:flag(g.card, "equip") ~= nil end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
