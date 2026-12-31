-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18494511, "Icejade Ran Aegirine", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 other \"Icejade\" card or WATER monster; Special Summon this card from your hand, then you can Special Summon 1 \"Icejade Token\" (Aqua/WATER/Level 3/ATK 0/DEF 0).",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "icejade" }, attribute = "WATER", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "this card from your hand, then you can Special Summon 1 \"Icejade", atk = 0, def = 0, level = 3, attribute = "WATER" })
    end,
  }
end)
