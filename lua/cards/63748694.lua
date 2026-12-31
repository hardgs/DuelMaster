-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63748694, "Gunkan Suship Shari Red", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can reveal 1 other \"Gunkan Suship Shari\" in your hand; Special Summon this card from your hand, then you can apply this effect.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"Gunkan\" monster from your Deck, except \"Gunkan Suship Shari\", " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gunkan" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
