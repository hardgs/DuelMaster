-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69890967, "Raviel, Lord of Phantasms", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "If your opponent Normal Summons a monster(s): Special Summon 1 \"Phantasm Token\" (Fiend-Type/DARK/Level 1/ATK 1000/DEF 1000) for each monster Summoned, but it cannot declare an attack.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "phantasm token" }, race = "Fiend", attribute = "DARK", kind = "monster", level = 1, isToken = true }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute 1 monster; this card gains ATK equal to the original ATK of the Tributed monster until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
