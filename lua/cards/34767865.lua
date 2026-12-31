-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34767865, "Cynet Ritual", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card can be used to Ritual Summon any Cyberse Ritual Monster. You must also Tribute monsters from your hand or field whose total Levels equal or exceed the Level of the Ritual Monster you Ritual Summon. If you control no monsters: You can banish this card and 1 Ritual Monster from the GY; Speci",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Cynet Tokens", atk = 0, def = 0, level = 4, attribute = "LIGHT" })
    end,
  }
end)
