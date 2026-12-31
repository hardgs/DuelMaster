-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68441986, "Ninjitsu Art of Mosquito Marching", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon up to 2 Level 4 or lower Insect monsters from your hand (with the same Level, if Summoning 2). If you control \"Number 2: Ninja Shadow Mosquito\": You can banish this card from your GY, then target face-up monsters your opponent controls up to the number of Insect monsters you control; ",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { race = "Insect", kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Hallucination", n = 1, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
