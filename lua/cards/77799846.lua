-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77799846, "Googly-Eyes Drum Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card; it gains 1000 ATK, until the end of your opponent's next turn.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed while it has Xyz Material: You can banish 1 \"Super Defense Robot\" monster from your Graveyard; Special Summon this card from your Graveyard, then, you can attach 1 \"Super Defense Robot\" monster from your Graveyard to this card as an Xyz Material.",
    condition = function(g) return kit.self_ok(g, "card") and g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "super defense robot" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
