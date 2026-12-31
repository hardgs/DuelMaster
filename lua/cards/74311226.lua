-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74311226, "Atlantean Dragoons", function(c)
  c:continuous{
    range = { "monster" },
    description = "All Level 3 or lower Sea Serpent-Type monsters you control can attack your opponent directly.",
    props = { "direct_attack" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Sea Serpent", kind = "monster", levelMax = 3 }, t, g) end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "When this card is sent to the Graveyard to activate a WATER monster's effect: Add 1 Sea Serpent-Type monster from your Deck to your hand, except \"Atlantean Dragoons\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Sea Serpent", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
