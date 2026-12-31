-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33393090, "Yowie", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Summoned (and no other cards): You can activate this effect; your opponent skips their next Draw Phase.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
