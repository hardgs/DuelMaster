-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53545926, "Token Support", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute any number of Tokens, then target 1 monster you control with 0 ATK; it gains ATK equal to the number Tributed x 1000 (until the end of this turn), and if it does, it can attack monsters up to the number Tributed during each Battle Phase this turn. At the end of your opponent's Battle",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", atk = 0 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "support tokens" }, race = "Beast", attribute = "EARTH", kind = "monster", level = 1, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
