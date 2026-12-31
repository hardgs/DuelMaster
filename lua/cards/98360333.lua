-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98360333, "Evil\u{2605}Twin Challenge", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Ki-sikil\" monster or 1 \"Lil-la\" monster in your GY; Special Summon it, then you can apply the following effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "ki-sikil", "lil-la" }, kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Immediately after this effect resolves, Link Summon 1 \"Evil\u{2605}Twin\" Link Monster u" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "extraSummon", kind = "link", sel = { t = "search", who = "me", where = "extra", filter = { names = { "evil\u{2605}twin" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
