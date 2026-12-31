-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13301895, "Fallen Paradise", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent cannot target \"Uria, Lord of Searing Flames\", \"Hamon, Lord of Striking Thunder\", \"Raviel, Lord of Phantasms\", or \"Armityle the Chaos Phantom\" in your Monster Zones with card effects, also those monsters cannot be destroyed by your opponent's card effects while you control them. If you ",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
