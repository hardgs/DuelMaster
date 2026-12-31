-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90173539, "World Dino Wrestling", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While you control a \"Dinowrestler\" monster, each player can attack with only 1 monster during each Battle Phase. If your \"Dinowrestler\" monster attacks an opponent's monster, it gains 200 ATK during damage calculation only. If your opponent controls more monsters than you do: You can banish this car",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dinowrestler" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
