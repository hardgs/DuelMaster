-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90829280, "Spirit of Yubel", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, also you take no damage from battles involving this card.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed: You can Special Summon 1 of your \"Yubel\" that is banished or in your hand, Deck, or GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave", "banished", "hand" }, filter = { names = { "yubel" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "hand" },
    speed = 1,
    event = "attack_declared",
    description = "When an opponent's monster declares an attack: You can Special Summon this card from your hand.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can add to your hand or Set 1 Spell/Trap from your Deck that mentions \"Yubel\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
