-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93053159, "Alba System Dogmatikalamity", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you control this Fusion Summoned card and have 6 or more Fusion Monsters in your GY with different names that mention \"Fallen of Albaz\" as material: You can send all cards in each player's Extra Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = { "extra", "deck" }, filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
