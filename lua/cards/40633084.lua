-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40633084, "Beetrooper Squad", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 non-Token Insect monster; Special Summon up to 1 \"Beetrooper Token\" (Insect/EARTH/Level 3/ATK 1000/DEF 1000) for every 1000 original ATK of that Tributed monster.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Insect", kind = "monster", notToken = true, isToken = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "beetrooper token" }, race = "Insect", attribute = "EARTH", kind = "monster", level = 3, isToken = true }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
