-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10755153, "Guardian Ceal", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can send 1 Equip Spell Card you control that is equipped to this card to the Graveyard to target 1 monster your opponent controls; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
