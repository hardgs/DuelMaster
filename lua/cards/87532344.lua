-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87532344, "Eternal Favorite", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can activate 1 of these effects (but you can only use each effect of \"Eternal Favorite\" once per turn); \u{25cf} Special Summon 1 of your \"Yubel\" monsters that is banished or in your GY. Neither player can activate cards or effects when that monster is Special Summoned.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "If you control \"Yubel\": Discard 1 card and send this face-up card to the GY; Fus" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "discard", n = 1, filter = { faceUp = true } })
        kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
