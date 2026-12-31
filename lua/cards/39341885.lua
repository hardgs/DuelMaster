-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39341885, "Radiant Typhoon Varuroon, the Marine Eidolon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can add 1 \"Mystical Space Typhoon\" from your Deck or GY to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "mystical space typhoon" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 2 face-up monsters on the field, including 1 \"Radiant Typhoon\" monster you control; place them face-up in their owners' Spell & Trap Zones as Continuous Spells.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "radiant typhoon" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
