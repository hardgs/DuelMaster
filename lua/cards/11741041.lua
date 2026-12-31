-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11741041, "Raigeki Bottle", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a monster you control declares an attack, place 1 Thunder Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Thunder", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can send this card with 4 or more Thunder Counters to the Graveyard; destroy all monsters your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
