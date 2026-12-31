-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50849686, "Flashforce Sword", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish (face-up) 1 random card from your opponent's hand (until the Standby Phase of the next turn), then if this card was Set before activation and it banished a monster, you can apply this effect based on its Level.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "4 or lower: Your opponent banishes all monsters with its same name from their ha", "5 or higher: Add 1 Level 5 or higher monster with the same Type, Attribute, and/" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
