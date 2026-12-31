-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74644400, "Psi-Reflector", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 \"Assault Mode Activate\", or 1 card that specifically lists \"Assault Mode Activate\" in its text, from your Deck to your hand, except \"Psi-Reflector\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "assault mode activate" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal 1 \"Assault Mode Activate\" in your hand, then target 1 monster in your GY that specifically lists \"Assault Mode Activate\" in its text, except \"Psi-Reflector\"; Special Summon it, and if you do, increase its Level by 1 to 4.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "assault mode activate", "psi-reflector" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "level", sel = { t = "target", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
