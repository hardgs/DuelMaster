-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71791814, "Magical Musketeer Max", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can activate 1 of these effects; \u{25cf} Add \"Magical Musket\" Spells/Traps with different names from your Deck to your hand, up to the number of monsters your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon \"Magical Musket\" monsters with different names from your Deck, up" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "magical musket" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
