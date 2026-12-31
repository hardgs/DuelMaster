-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63181559, "Trickstar Diffusion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects; \u{25cf} Fusion Summon 1 \"Trickstar\" Fusion Monster from your Extra Deck, by banishing its materials from your GY.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Immediately after this effect resolves, Link Summon 1 \"Trickstar\" Link Monster. " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "extraSummon", kind = "link", sel = { t = "search", who = "me", where = "extra", filter = { names = { "trickstar" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
