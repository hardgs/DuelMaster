-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47060528, "Sakra Vendirage", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 material from this card, then target 1 Level/Rank 4 Psychic monster in your GY, except \"Sakra Vendirage\"; Special Summon it.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "sakra vendirage" }, race = "Psychic", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster(s) is Special Summoned, while this card is in your Monster Zone (except during the Damage Step): You can target 1 other face-up monster on the field; that monster's name becomes \"Sakra Vendirage\" until the End Phase.",
    condition = function(g) return true end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true, excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
