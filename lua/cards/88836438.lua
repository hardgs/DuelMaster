-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88836438, "Spright Smashers", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 1 \"Springans\", \"Therion\" or \"Spright\" card from your hand or GY, then activate 1 of these effects; \u{25cf} Special Summon 1 \"Springans\" monster from your Deck.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"Therion\" monster from your GY.", "Banish 1 Level/Rank/Link 2 monster you control and 1 card your opponent controls" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "therion" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", isLink = true }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
