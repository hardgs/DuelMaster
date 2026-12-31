-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61888819, "Steelswarm Origin", function(c)
  c:ignition{
    range = { "monster" },
    description = "While this card points to a monster, neither player can target it with card effects, also it cannot be destroyed by battle or card effects.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a monster(s) on the field is destroyed by battle or by card effect: You can Special Summon Level 4 or lower \"lswarm\" monsters from your Deck in Defense Position, up to the number destroyed.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "lswarm" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
