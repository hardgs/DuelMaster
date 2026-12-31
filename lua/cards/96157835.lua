-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96157835, "Raidraptor - Arsenal Falcon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 material from this card; Special Summon 1 Level 4 Winged Beast monster from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Winged Beast", kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the GY while it has a \"Raidraptor\" monster as material: You can Special Summon 1 \"Raidraptor\" Xyz Monster from your Extra Deck, except \"Raidraptor - Arsenal Falcon\", and if you do, attach this card from your GY to it as material.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "raidraptor" }, kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
