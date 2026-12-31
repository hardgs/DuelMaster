-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74641045, "Madolche Puddingcess", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you have no monsters in your Graveyard, this card gains 800 ATK and DEF.",
    stat = { atk = 800, def = 800 },
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "After damage calculation, when this card battles an opponent's monster: You can target 1 card your opponent controls; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
