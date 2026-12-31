-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24215921, "Gruesome Grave Squirmer", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Fiend monster (Quick Effect): You can Special Summon this card from your hand, then you can destroy 1 \"Yubel\", or 1 monster that mentions it, in your Monster Zone.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "yubel" } }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; Special Summon 1 Fiend monster with 0 ATK/DEF from your hand or GY, except \"Gruesome Grave Squirmer\".",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { race = "Fiend", kind = "monster", atk = 0 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
