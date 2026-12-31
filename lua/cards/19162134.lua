-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19162134, "Dueltaining", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "For each player, the first time they do each of the following per turn, they draw 2 cards.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 5 monsters with different Levels at the same time.", "1 monster they control battles 5 times.", "Activate a card or effect as Chain Link 5 or higher.", "Roll 1 six-sided die, or toss a coin, 5 times.", "Take damage that made their LP 500 or less." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 5, max = 5 } }, pos = "attack" })
      end
    end,
  }
end)
