-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14959144, "Ultimate Bright Knight Ursatron Alpha", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control an \"Ursarctic\" or \"Drytron\" monster other than \"Ultimate Bright Knight Ursatron Alpha\": You can Special Summon this card from your hand, then you can add 1 \"Ursarctic\" or \"Drytron\" Spell/Trap from your Deck to your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ursarctic", "drytron" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
