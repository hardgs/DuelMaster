-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70564929, "Abyss Script - Abysstainment", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "You can Tribute 1 \"Abyss Actor\" monster, then target 1 \"Abyss Script\" Spell in your GY; Set it to your field. You can use this effect of \"Abyss Script - Abysstainment\" up to twice per turn.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "abyss actor" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "abyss script" }, kind = "spell" } })
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this Set card in its owner's control is destroyed by an opponent's card effect, and you have a face-up \"Abyss Actor\" Pendulum Monster in your Extra Deck: You can Special Summon any number of \"Abyss Actor\" Pendulum Monsters from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "abyss actor" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
