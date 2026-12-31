-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29047353, "Aquarium Stage", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "WATER monsters you control cannot be destroyed by battle with a non-WATER monster. \"Aquaactress\" monsters you control are unaffected by your opponent's monster effects.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ attribute = "WATER", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent from the field to the Graveyard: You can target 1 Aqua-Type monster in your Graveyard; Special Summon it, also you cannot Special Summon monsters for the rest of this turn, except Aqua-Type monsters.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Aqua", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
