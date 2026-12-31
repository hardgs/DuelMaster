-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38601126, "Robot Buster Destruction Sword", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can target 1 \"Buster Blader\" you control; equip this monster from your hand or your side of the field to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "buster blader" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can send this Equip Card to the Graveyard; the monster that was equipped with this card gains 1000 ATK until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
