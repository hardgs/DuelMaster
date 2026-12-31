-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93347961, "Elemental HERO Flame Wingman - Infernal Rage", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can add 1 card with \"Favorite\" in its name from your Deck or GY to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "favorite" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card that was Fusion Summoned using a Normal Monster(s) as material; Special Summon 1 Level 7 or lower \"Elemental HERO\" monster from your Deck or Extra Deck that cannot be Normal Summoned/Set, ignoring its Summoning conditions.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "elemental hero" }, kind = "monster", levelMax = 7 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
