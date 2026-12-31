-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62968263, "Galaxy-Eyes Afterglow Dragon", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Galaxy-Eyes\" monster: You can Special Summon this card from your hand in Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is detached from an Xyz Monster to activate that monster's effect: You can take 1 \"Galaxy-Eyes Photon Dragon\" from your hand or Deck, and either Special Summon it, or attach it to an Xyz Monster you control as material, then if you activated this effect during the Battle Phase, double t",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "scaleStat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "number" }, kind = "monster", isXyz = true }, n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "permanent" })
    end,
  }
end)
