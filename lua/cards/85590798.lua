-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85590798, "Starry Knight Ceremony", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During your Main Phase: You can reveal 1 LIGHT Fairy monster in your hand, and if you do, add 1 Level 7 LIGHT Dragon monster from your Deck to your hand, then place that revealed monster on the bottom of your Deck. If your opponent activates a card or effect: You can Special Summon 1 Level 7 LIGHT D",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dragon", attribute = "LIGHT", kind = "monster", level = 7 }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "bottom" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dragon", attribute = "LIGHT", kind = "monster", level = 7 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
