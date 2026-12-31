-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20032555, "Gimmick Puppet Egg Head", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can discard 1 \"Gimmick Puppet\" monster, then activate 1 of these effects; \u{25cf} Inflict 800 damage to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "gimmick puppet" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "This card's Level becomes 8 until the End Phase." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, value = 8, dur = "permanent" })
      end
    end,
  }
end)
