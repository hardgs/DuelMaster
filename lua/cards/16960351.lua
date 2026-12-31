-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16960351, "Dracocension", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute 1 Dragon-Type monster that has a Level; Special Summon, from your Deck, 1 Wyrm-Type monster with the same Level as the Tributed monster's original Level, and if you do, any monster destroyed by battle with that monster is shuffled into the Deck instead of going to the ",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Dragon", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
