-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71645463, "Dragunity Quirinus", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your \"Dragunity\" monsters cannot be destroyed by battle while this card is equipped with an Equip Card.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "dragunity" }, kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can add 1 \"Dragunity\" Spell/Trap from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dragunity" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "You can target 1 other \"Dragunity\" Monster Card you control; return it to the hand/Extra Deck, then you can Special Summon 1 \"Dragunity\" monster from your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "dragunity" }, kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "dragunity" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
