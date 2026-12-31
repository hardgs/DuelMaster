-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18438874, "Evil Mind", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Fiend monster: Activate 1 of these effects, based on the number of monsters in your opponent's GY; \u{25cf} 1+: Draw 1 card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "4+: Add 1 \"HERO\" monster or 1 \"Dark Fusion\" from your Deck to your hand.", "10+: Add 1 \"Polymerization\" Spell or 1 \"Fusion\" Spell from your Deck to your han" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "hero", "dark fusion" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "polymerization", "fusion" }, kind = "spell", isFusion = true }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
