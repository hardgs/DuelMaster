-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92269002, "Tri-Brigade Hammer", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects (but you can only use each effect of \"Tri-Brigade Hammer\" once per turn); \u{25cf} Add 1 \"Tri-Brigade\" Spell/Trap from your Deck to your hand, except \"Tri-Brigade Hammer\".",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Banish any number of \"Tri-Brigade\" cards from your GY; Special Summon 1 \"Tri-Bri" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "tri-brigade" } }, n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck", "banished" }, filter = { names = { "tri-brigade" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
