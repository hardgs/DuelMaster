-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78534861, "Scareclaw Kashtira", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can Special Summon this card from your hand, and if you do, banish 1 \"Kashtira\" or \"Scareclaw\" card from your hand or GY.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = { "grave", "hand" }, filter = { names = { "kashtira", "scareclaw" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
