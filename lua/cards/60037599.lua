-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60037599, "Drytron Gamma Eltanin", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 other \"Drytron\" monster, or 1 Ritual Monster, from your hand or field; Special Summon this card from your hand or GY in Defense Position, then you can Special Summon 1 \"Drytron\" monster with 2000 ATK from your GY, except \"Drytron Gamma Eltanin\".",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "drytron" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "drytron" }, kind = "monster", atk = 2000 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
