-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97383507, "Dark Templar @Ignister", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card destroys an opponent's monster by battle: You can Special Summon 1 Cyberse monster from your GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Cyberse", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
