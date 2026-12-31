-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56787189, "New Frontier", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent Special Summons a Ritual, Fusion, Synchro, Xyz, and/or Link Monster(s) (except during the Damage Step): You can activate 1 of these effects; \u{25cf} Add 1 \"Fallen of Albaz\", or 1 monster that mentions it, from your Deck to your hand.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"Fallen of Albaz\", or 1 monster that mentions it, from your han" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "fallen of albaz" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
