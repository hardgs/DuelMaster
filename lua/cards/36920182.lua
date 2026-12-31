-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36920182, "Realm Resonance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects; \u{25cf} Special Summon 1 monster with 1500 ATK/2100 DEF from your GY.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Shuffle into the Deck, 1 of your \"Visas Starfrost\" and 4 of your monsters with 1" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "visas" }, kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
