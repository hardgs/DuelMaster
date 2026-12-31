-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82105704, "Purrely Happy Memory", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Choose 1 card on the field, and until the end of the next turn, the first time it would be destroyed by card effect, it is not destroyed. After choosing a card, then you can apply the following effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Discard 1 card, and if you do, Special Summon 1 Level 1 \"Purrely\" monster from y", "This card can attack monsters a number of times each Battle Phase, up to the num" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "discard", n = 1, filter = {} })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "purrely" }, kind = "monster", level = 1 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
