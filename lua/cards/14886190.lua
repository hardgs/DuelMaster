-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14886190, "Virtual World City - Kauwloon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Place 1 \"Virtual World Gate\" card from your Deck face-up in your Spell & Trap Zone, then you can apply any of the following effect(s) in sequence, based on the number of \"Virtual World Gate\" cards you control.\n\u{25cf} 2+: All \"Virtual World\" monsters you control gain 200 ATK this turn.\n\u{25cf} 3+: Send the top ",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { " cards you control.\n\u{25cf} 2+: all " }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
      kit.op(g, { op = "mill", who = "me", n = 3 })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "virtual world" }, kind = "monster" }, n = { min = 4, max = 4 } }, pos = "attack" })
    end,
  }
end)
