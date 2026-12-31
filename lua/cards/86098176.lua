-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86098176, "Assault Lich", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can Special Summon 1 monster that mentions \"Assault Mode Activate\", or 1 Level 4 or lower Zombie monster, from your GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "assault mode activate" }, race = "Zombie", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the GY as Synchro Material: You can add 1 \"Assault Slash\" or \"Assault Counter\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "assault slash", "assault counter" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
