-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(938717, "Boot-Up Corporal - Command Dynamo", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target up to 2 Machine \"Gadget\" monsters you control or in your GY with different names; Special Summon this card from your hand, then equip those targets to this card (regardless of their Type).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "grave", who = "me", filter = { names = { "gadget" }, race = "Machine", kind = "monster" } })
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
