-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15306543, "Stars Align Above the Shrine", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Ritual Summon 1 WIND Ritual Monster from your Deck, by Tributing Spirit monsters and/or \"Shinobird Token(s)\" from your field, whose total Levels equal or exceed the Ritual Monster's Level. Twice per turn, if a face-up WIND monster(s) you control is returned to your hand (excep",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Set 1 \"Stars Align across the Milky Way\" directly from your Deck." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "stars align across the milky way" } }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
