-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90276649, "Couplet the Melodious Songstress", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you do not control any face-up monsters, other than \"Melodious\" monsters: You can add 1 \"Melodious\" Spell/Trap from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "melodious" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "hand" },
    speed = 1,
    event = "added_to_hand",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is added to your hand, except by drawing it for your normal draw: You can reveal this card; Special Summon 1 Level 4 or lower \"Melodious\" monster from your hand or GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "melodious" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
