-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(923596, "Geargiarmor", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can change this card to face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this card is flipped face-up: You can add 1 \"Geargia\" monster from your Deck to your hand, except \"Geargiarmor\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "geargia" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
