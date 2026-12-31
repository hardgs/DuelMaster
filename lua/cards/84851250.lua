-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84851250, "Windwitch - Blizzard Bell", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters, or all monsters you control are \"Windwitch\" monsters, you can Normal Summon this card without Tributing.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's Main Phase, if you control a \"Windwitch\" monster other than \"Windwitch - Blizzard Bell\" (Quick Effect): You can send this card from your hand or field to the GY; inflict 500 damage to your opponent.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) and #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "windwitch", "windwitch - blizzard bell" }, kind = "monster" } }, g) > 0 end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
