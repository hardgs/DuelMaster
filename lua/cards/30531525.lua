-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30531525, "Enchanting Fitting Room", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 800 LP; excavate the top 4 cards of your Deck and Special Summon all excavated Level 3 or lower Normal Monsters, also, after that, shuffle the rest back into your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMax = 3 }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
